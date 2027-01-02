'use strict';
// Keeps a copy of the build listed in offline-manifest.json
// (scripts/web_offline_manifest.dart). A page opens from the copy when the
// server does not answer within 5 seconds, fails (a Wi-Fi login page fails
// HTTPS) or reports a server error, otherwise from the network. All its files
// then come from the same place.

const scope = self.registration.scope;
const manifestUrl = scope + 'offline-manifest.json';
const pendingUrl = scope + 'offline-pending';
const fontsUrl = scope + 'fallback-fonts/';
const copies = `meshcore-open ${scope} build `;
const fonts = `meshcore-open ${scope} fonts`;
// build_pipe adds ?v= to some file names.
const options = { ignoreSearch: true, ignoreVary: true };
const online = new Set();
let updating;
// open() and promote() take turns, so a switch can't delete the copy between
// a page picking it and marking itself as opened from it.
let turn = Promise.resolve();

self.addEventListener('install', () => self.skipWaiting());

// Lets a first visit save the fallback fonts it uses from now on.
self.addEventListener('activate', (event) => event.waitUntil(clients.claim()));

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET' || !request.url.startsWith(scope)) return;
  if (request.mode === 'navigate') {
    // Safari before 16 has no resultingClientId.
    if (event.resultingClientId) event.respondWith(open(event));
    return;
  }
  if (online.has(event.clientId) && !request.url.startsWith(fontsUrl)) return;
  event.respondWith(serve(event));
});

// Sent by flutter_bootstrap.js once the app has shown, so the copy does not
// download while the page loads the same files.
// Each page asks for the manifest itself, so a stalled request does not hold
// back later ones; only one download runs at a time.
self.addEventListener('message', (event) => {
  event.waitUntil(
    fetchManifest()
      .then((manifest) => {
        if (!manifest) return prune();
        updating ??= refresh(manifest).finally(() => (updating = null));
        return updating;
      })
      .catch(() => {}),
  );
});

// Null when the server has no valid manifest: no copy is kept then.
async function fetchManifest() {
  const response = await fetch(manifestUrl, { cache: 'no-store' });
  const { status } = response;
  if (status >= 500 || status === 408 || status === 429) {
    throw new Error('Server error');
  }
  const manifest = await response.json().catch(() => null);
  return response.ok && manifest?.build ? manifest : null;
}

async function open(event) {
  const page = fetch(event.request);
  try {
    const [response, manifest] = await Promise.race([
      Promise.all([page, fetchManifest()]),
      new Promise((resolve, reject) => setTimeout(reject, 5000)),
    ]);
    const { status } = response;
    if (status >= 500 || status === 408 || status === 429) {
      throw new Error('Server error');
    }
    online.add(event.resultingClientId);
    // An older release without the copy does not ask for updates.
    if (!manifest) event.waitUntil(prune());
    return response;
  } catch {
    const pick = async () => {
      await promote().catch(() => {});
      const copy = await currentCopy();
      if (!copy) return;
      // Remembered in the copy with the time, as the worker can stop between
      // requests.
      const id = event.resultingClientId;
      await copy.put(clientUrl(id), new Response(Date.now())).catch(() => {});
      return copy.match(scope + 'index.html');
    };
    const index = await (turn = turn.then(pick).catch(() => {}));
    if (!index) return page;
    // A new response, as a navigation refuses one saved after a redirect.
    return new Response(index.body, index);
  }
}

async function serve(event) {
  const request = event.request;
  const saved = { ...options, cacheName: fonts };
  const copy = await currentCopy();
  if (copy && (await copy.match(clientUrl(event.clientId)))) {
    return (
      (await copy.match(request, options)) ??
      (await caches.match(request, saved)) ??
      fetch(request)
    );
  }
  try {
    const response = await fetch(request);
    if (request.url.startsWith(fontsUrl) && response.ok) {
      const cache = await caches.open(fonts);
      await cache.put(request, response.clone()).catch(() => {});
    }
    return response;
  } catch (error) {
    return (await caches.match(request, saved)) ?? Promise.reject(error);
  }
}

// Saves every file into a new cache, reusing unchanged ones from the current
// copy, and marks it pending once all are in place and checked.
async function refresh(manifest) {
  const old = await currentCopy();
  const oldManifest = old && (await (await old.match(manifestUrl)).json());
  if (oldManifest?.build === manifest.build) {
    // Drops a newer copy waiting to switch after the host rolled back.
    const drop = async () => {
      for (const name of await caches.keys()) {
        if (name.startsWith(copies) && name !== copies + manifest.build) {
          await caches.delete(name);
        }
      }
    };
    await (turn = turn.then(drop).catch(() => {}));
    return;
  }
  const name = copies + manifest.build;
  const cache = await caches.open(name);
  for (const [file, hash] of Object.entries(manifest.files)) {
    const url = scope + file;
    if (await cache.match(url)) continue;
    let response = oldManifest?.files[file] === hash && (await old.match(url));
    if (!response) {
      response = await fetch(url, { cache: 'no-cache' });
      const bytes = await response.clone().arrayBuffer();
      const digest = await crypto.subtle.digest('SHA-256', bytes);
      const hex = Array.from(new Uint8Array(digest), (b) =>
        b.toString(16).padStart(2, '0'),
      ).join('');
      if (!response.ok || hex !== hash) throw new Error(`Bad ${url}`);
    }
    await cache.put(url, response);
  }
  await cache.put(pendingUrl, new Response(JSON.stringify(manifest)));
  await (turn = turn.then(promote).catch(() => {}));
}

// Switches to the newest pending copy once no page opened from the current
// one is open.
async function promote() {
  for (const name of (await caches.keys()).reverse()) {
    if (!name.startsWith(copies)) continue;
    const cache = await caches.open(name);
    const pending = await cache.match(pendingUrl);
    if (!pending) continue;
    if (await prune(name)) {
      await cache.put(manifestUrl, pending);
      await cache.delete(pendingUrl);
    }
    return;
  }
}

async function currentCopy() {
  for (const name of await caches.keys()) {
    if (!name.startsWith(copies)) continue;
    const cache = await caches.open(name);
    if (await cache.match(manifestUrl)) return cache;
  }
}

// Deletes the other copies, unless a page opened from the current copy is
// still open, or was opened in the last 10 seconds: Firefox does not find a
// page until it starts loading.
async function prune(keep) {
  const copy = await currentCopy();
  for (const request of copy ? await copy.keys() : []) {
    if (!request.url.startsWith(clientUrl(''))) continue;
    const opened = Number(await (await copy.match(request)).text());
    const id = request.url.slice(clientUrl('').length);
    // abs: a clock set back later must not keep the copy for good.
    if (Math.abs(Date.now() - opened) < 10000 || (await clients.get(id))) {
      return false;
    }
  }
  for (const name of await caches.keys()) {
    if (name.startsWith(copies) && name !== keep) await caches.delete(name);
  }
  return true;
}

function clientUrl(id) {
  return `${scope}offline-client/${id}`;
}
