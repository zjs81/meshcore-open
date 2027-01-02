{{flutter_js}}
{{flutter_build_config}}
// Fallback fonts come from this host (scripts/web_fallback_fonts.dart), not fonts.gstatic.com.
_flutter.loader.load({
  config: {
    fontFallbackBaseUrl: new URL('fallback-fonts/', document.baseURI).href,
  },
});
// The offline copy (web/offline_service_worker.js) updates after the app has
// shown, so it does not slow the first load.
if ('serviceWorker' in navigator) {
  window.addEventListener('flutter-first-frame', () => {
    navigator.serviceWorker.register('offline_service_worker.js').catch(() => {});
    navigator.serviceWorker.ready.then((r) => r.active.postMessage('update'));
  }, { once: true });
}
