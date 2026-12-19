// npm install --no-save ajv && node validate.mjs
// Validates every *.profile.json in this folder (and fixtures/*.profile.json, if present) against the schema.
import Ajv2020 from "ajv/dist/2020.js";
import { existsSync, readFileSync, readdirSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
const root = dirname(fileURLToPath(import.meta.url));
const fixtures = join(root, "fixtures");
const schema = JSON.parse(readFileSync(join(root, "telemetry-label-profile.schema.json"), "utf8"));
const validate = new Ajv2020({ allErrors: true, strict: true, strictRequired: false }).compile(schema);

// Rules JSON Schema can't express. Mirrors TelemetryLabelProfile.fromJson in the app.
function extraChecks(p) {
  const errs = [];
  const seen = new Set();
  for (const c of p.channels ?? []) {
    const k = c.channel + "/" + c.lppType;
    if (seen.has(k)) errs.push("duplicate channel/lppType " + k);
    seen.add(k);
  }
  if (!(p.channels?.length) && !(p.sensorRules?.length)) errs.push("profile has no channels and no sensorRules");
  for (const [i, r] of (p.sensorRules ?? []).entries()) {
    if (r.channelRange && r.channelRange.min > r.channelRange.max) errs.push("sensorRules[" + i + "] channelRange min > max");
    const types = new Set();
    for (const l of r.labels ?? []) {
      if (types.has(l.lppType)) errs.push("sensorRules[" + i + "] duplicate lppType " + l.lppType);
      types.add(l.lppType);
    }
  }
  if (p.match) { try { new RegExp(p.match.firmwareVersionRegex); } catch (e) { errs.push("bad regex: " + e.message); } }
  return errs;
}

const samples = {
  "rak-lte-repeater.profile.json": [
    ["MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097 (2026-12-14) based on MeshCore v1.19.0", true],
    ["MeshCore RAK LTE Repeater 1.0.0-beta.1 build ce3cb097", true],
    ["MeshCore RAK LTE Repeater 1.2.3 build abc", true],
    ["v1.19.0", false],
    ["MeshCore-LTE-Repeater 18.2", false],
    ["MeshCore RAK LTE Repeater 2.0.0", false],
  ],
};

let bad = 0;
const files = [
  ...readdirSync(root).filter((n) => n.endsWith(".profile.json")).map((n) => [n, join(root, n)]),
  ...(existsSync(fixtures) ? readdirSync(fixtures) : []).filter((n) => n.endsWith(".profile.json")).map((n) => ["fixtures/" + n, join(fixtures, n)]),
];
for (const [f, path] of files) {
  const p = JSON.parse(readFileSync(path, "utf8"));
  const errs = [];
  if (!validate(p)) errs.push(...validate.errors.map((e) => e.instancePath + " " + e.message));
  errs.push(...extraChecks(p));
  for (const [s, want] of samples[f] ?? []) if (new RegExp(p.match.firmwareVersionRegex).test(s) !== want) errs.push("regex " + (want ? "missed" : "matched") + ": " + s);
  // Negative checks: the schema must reject an unknown field and a bad lppType ...
  const broken = structuredClone(p);
  (broken.channels.length ? broken.channels[0] : broken.sensorRules[0].labels[0]).lppType = "digital";
  broken.extra = 1;
  if (validate(broken)) errs.push("schema accepted a broken copy");
  // ... and sensorRules under schemaVersion 1.
  if (p.sensorRules) {
    const v1 = structuredClone(p); v1.schemaVersion = 1;
    if (validate(v1)) errs.push("schema accepted sensorRules with schemaVersion 1");
    const flipped = structuredClone(p); flipped.sensorRules[0].channelRange = { min: 9, max: 3 };
    if (!extraChecks(flipped).some((e) => e.includes("min > max"))) errs.push("min > max not caught");
  }
  const n = (p.channels?.length ?? 0) + " channels, " + (p.sensorRules?.length ?? 0) + " sensor rules, v" + p.schemaVersion;
  console.log((errs.length ? "FAIL " : "OK   ") + f + " (" + n + ")" + (errs.length ? "\n  " + errs.join("\n  ") : ""));
  bad += errs.length ? 1 : 0;
}
process.exit(bad ? 1 : 0);
