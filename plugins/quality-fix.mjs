// OpenCode plugin: the SessionStart equivalent for opencode-quality-fix.
//
// VERIFIED (2026-12-05, from the OpenCode plugin docs and plugin
// references, not from memory): OpenCode has NO config-based shell
// hooks like Claude Code's SessionStart. Hooks are plugins, loaded
// from `.opencode/plugins/` (project) or `~/.config/opencode/plugins/`
// (global). The closest equivalent to "run this when a session
// starts" is the `experimental.chat.system.transform` hook: it runs
// when the system prompt is built and can push context into it.
// This plugin uses it to re-inject the resume line — but ONLY while
// a `quality-fix-state.md` file exists in the project root, so a
// normal session gets nothing extra.
//
// WHY FILE-BASED: superpowers #2765 — an in-memory bootstrap is
// lost after context compaction and never re-injected. This plugin
// re-reads the state file on every system-prompt build, so the
// resume note survives compaction. Deleting the state file (which
// the skill says to do when the report is delivered) turns the
// injection off.
//
// COMPACTION HOOK (VERIFIED 2026-12-05, official OpenCode plugin
// docs, https://opencode.ai/v1/docs/plugins/): the
// `experimental.session.compacting` hook fires before the LLM
// generates a continuation summary, with signature
// `(input, output)`; `output.context.push(...)` injects context
// into the compaction prompt, and setting `output.prompt` would
// replace the whole prompt (this plugin never does that — it only
// adds one line). So the plugin ALSO pushes the resume line into
// the compaction prompt while the state file exists: the summary
// itself then carries "read quality-fix-state.md first", and the
// resumed session re-injects it through the system transform
// above. Belt and braces: the summary carries the pointer, and
// the system prompt re-injects it on every build.
//
// LIMITS, STATED HONESTLY:
// - Both hook names start with `experimental.` — OpenCode may
//   rename them. If the resume line stops appearing, check the
//   current plugin docs for the new hook names.
// - `session.created` fires after init and cannot inject context by
//   itself, so this plugin does not use the `event` hook; the
//   transform hook above is the real injection point.
// - The plugin never sends a prompt or a message on its own; it
//   only adds one line to the system prompt while work is in flight.
//
// Install (project): cp plugins/quality-fix.mjs .opencode/plugins/
// Install (global):  cp plugins/quality-fix.mjs ~/.config/opencode/plugins/
// Test: node plugins/test-quality-fix-plugin.mjs (no OpenCode needed).
import { existsSync } from "node:fs";
import { join } from "node:path";

const STATE_FILE = "quality-fix-state.md";

const RESUME_LINE =
  "A quality-fix session was in progress in this project. " +
  "Read quality-fix-state.md in the project root first and " +
  "continue from the first unfinished step — never redo finished " +
  "steps or guess where the work stopped.";

export default async function QualityFixPlugin({ directory }) {
  const statePath = join(directory, STATE_FILE);
  return {
    "experimental.chat.system.transform": async (_input, output) => {
      if (existsSync(statePath)) {
        output.system.push(RESUME_LINE);
      }
    },
    // Verified 2026-12-05 from the official OpenCode plugin docs
    // (https://opencode.ai/v1/docs/plugins/): fires before the LLM
    // generates the continuation summary; output.context strings
    // are appended to the compaction prompt. Pushing the resume
    // line here makes the summary itself carry the pointer to the
    // state file, so the resumed session knows where to continue.
    "experimental.session.compacting": async (_input, output) => {
      if (existsSync(statePath)) {
        output.context.push(RESUME_LINE);
      }
    },
  };
}
