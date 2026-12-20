---
name: ts-make-scripts
description: Create and evolve make.ts scripts — ad-hoc shell commands captured as reproducible Deno+dax scripts following matklad's pattern
---

## Purpose

Capture repeated or evolving shell work in a small `make.ts` script using
Deno and dax. Start with the user's task, not a general-purpose build system.
For an existing script, preserve its structure, imports, and unrelated commands.

## Starting point

```ts
#!/usr/bin/env -S deno run --allow-all
import $ from "jsr:@david/dax@0.44.2";

async function main() {
  // Commands for the requested task.
}

if (import.meta.main) {
  await main();
}
```

The shebang grants broad Deno permissions. Keep that choice explicit for a
trusted local script; narrow permissions when the script's scope permits.
Creating the script does not authorize running destructive or external actions.

Use inline, pinned `jsr:` / `npm:` imports. Preserve an existing Deno setup
rather than replacing it. Add `@std/cli/parse-args` or `neverthrow` only when
the task needs flags or typed error handling.

## Re-running and cleanup

- Re-running should be safe. Check whether outputs can be reused or replaced;
  do not blindly kill processes or delete output to make a run idempotent.
- Clean up temporary resources this invocation owns using `try/finally`.
  Track exact paths, process handles, and resource IDs. Leave requested
  deliverables and intentionally persistent services in place.
- Use `Deno.makeTempFile()` / `Deno.makeTempDir()` for temporary paths.
- Use `.noThrow()` only for an expected failure and inspect unexpected cleanup
  errors; do not hide a failed main command.
- If caching matters, document what is cached and how to refresh it. Add a
  `--fresh` flag when useful, not a flag framework for every script.

Keep functions top-level and the script readable. Use dax for commands and
`.text()` / `.json()` when output is needed.

## Optional complexity

Read [advanced patterns](references/advanced-patterns.md) only when adding
long-running cancellation, background processes, concurrency, or CLI flags.
Keep simple sequential scripts simple.

## Hand off

Make the script executable when it is intended to run as `./make.ts`.
Run appropriate formatting and syntax/type checks available in the project.
Execute it only when its effects are within the user's request.

Leave tracking and ignore rules alone by default. Add a local ignore entry only
when the user wants a private scratch script, not when the script should be
shared. Return its path, invocation, and any effects or requirements worth noting.
