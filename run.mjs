import { readFileSync } from "node:fs";
const html = readFileSync(new URL("../index.html", import.meta.url), "utf8");
const cr = readFileSync(new URL("../src/ara4050.cr", import.meta.url), "utf8");
const checks = [
  ["title", html.includes("ARA 4050")],
  ["english", html.includes('"en"')], ["portuguese", html.includes('"pt"')], ["spanish", html.includes('"es"')],
  ["language selector", html.includes('id=lang')], ["local storage", html.includes("localStorage")],
  ["crystal module", cr.includes("module Ara4050")], ["crystal ideas", cr.includes("IDEAS")],
];
let fail = 0;
for (const [name, ok] of checks) { console.log((ok ? "ok" : "FAIL") + " - " + name); if (!ok) fail++; }
if (fail) process.exit(1);
console.log("ARA 4050: all checks passed");
