// Test for plugins/quality-fix.mjs. No OpenCode needed: it calls
// the plugin factory with a stubbed { directory } and invokes both
// hooks with fake input/output objects, the same way OpenCode
// would — the system transform with { system: [] }, the compacting
// hook with { context: [] } (verified 2026-12-05 from the official
// OpenCode plugin docs: output.context strings are appended to
// the compaction prompt).
// Usage: node plugins/test-quality-fix-plugin.mjs
// Exit 0 when all four cases behave, else 1.
import { mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import QualityFixPlugin from "./quality-fix.mjs";

const SYSTEM_HOOK = "experimental.chat.system.transform";
const COMPACT_HOOK = "experimental.session.compacting";
let failures = 0;

async function check(name, dir, hook, field, wantLines) {
  const hooks = await QualityFixPlugin({ directory: dir });
  if (typeof hooks[hook] !== "function") {
    console.log(`FAIL ${name}: hook ${hook} missing`);
    failures += 1;
    return;
  }
  const output = { [field]: [] };
  await hooks[hook]({ sessionID: "test-session" }, output);
  const ok =
    output[field].length === wantLines &&
    (wantLines === 0 ||
      (output[field][0].includes("quality-fix-state.md") &&
        output[field][0].includes("first unfinished step")));
  console.log(
    `${ok ? "PASS" : "FAIL"} ${name}: ${output[field].length} line(s) injected (want ${wantLines})`,
  );
  if (!ok) failures += 1;
}

const withState = mkdtempSync(join(tmpdir(), "qf-with-state-"));
const withoutState = mkdtempSync(join(tmpdir(), "qf-no-state-"));
try {
  writeFileSync(
    join(withState, "quality-fix-state.md"),
    "step 3 done; step 4 unfinished\n",
  );
  await check(
    "system transform, state file present -> resume line injected",
    withState,
    SYSTEM_HOOK,
    "system",
    1,
  );
  await check(
    "system transform, no state file -> nothing injected",
    withoutState,
    SYSTEM_HOOK,
    "system",
    0,
  );
  await check(
    "compacting hook, state file present -> resume line in context",
    withState,
    COMPACT_HOOK,
    "context",
    1,
  );
  await check(
    "compacting hook, no state file -> nothing injected",
    withoutState,
    COMPACT_HOOK,
    "context",
    0,
  );
} finally {
  rmSync(withState, { recursive: true, force: true });
  rmSync(withoutState, { recursive: true, force: true });
}

console.log(failures === 0 ? "RESULT: PASS" : "RESULT: FAIL");
process.exit(failures === 0 ? 0 : 1);
