# Optional Deno and dax patterns

Use these examples only for scripts that need cancellation, concurrency, or flags.

## SIGINT and AbortController

Only add when the script does long-running parallel work, background processes,
or manages a server lifecycle. Don't add it for simple sequential scripts.

When needed, use this pattern:

```ts
const abort = new AbortController();
let interrupted = false;

Deno.addSignalListener("SIGINT", () => {
  if (interrupted) Deno.exit(130);
  interrupted = true;
  console.error("\nInterrupted, cleaning up...");
  abort.abort();
});

// Pass abort.signal to long-running commands:
await $`long-running-cmd`.signal(abort.signal).noThrow();
```

## dax patterns reference

- `` await $`cmd arg1 arg2` `` — run command, throw on non-zero exit
- `` await $`cmd`.text() `` — capture stdout as string
- `` await $`cmd`.json() `` — capture stdout as parsed JSON
- `` await $`cmd`.noThrow() `` — don't throw on non-zero exit
- `` await $`cmd`.quiet() `` — suppress all output
- `` await $`cmd`.quiet("stdout") `` — suppress only stdout
- `` await $`cmd`.env({ KEY: "val" }) `` — pass environment variables
- `` await $`cmd`.signal(abort.signal) `` — propagate cancellation
- `` $`cmd`.spawn() `` — spawn without awaiting (for background processes)
- `` await $.sleep("5s") `` — sleep with human-readable duration
- `$.log()`, `$.logStep()`, `$.logLight()`, `$.logWarn()`, `$.logError()` — structured logging

## Concurrency

Use `Promise.all` for parallel work:

```ts
await Promise.all([
  $`curl https://api.example.com/endpoint-1`,
  $`curl https://api.example.com/endpoint-2`,
]);
```

Use `.spawn()` for background processes that outlive a single await:

```ts
const server = $`./serve`.spawn();
try {
  await $`curl http://localhost:8080/health`;
  // ... do work ...
} finally {
  server.kill();
  await server;
}
```

## CLI flags (when needed)

```ts
import { parseArgs } from "jsr:@std/cli@1.0.27/parse-args";

const flags = parseArgs(Deno.args, {
  boolean: ["fresh", "verbose"],
  string: ["target"],
  default: { fresh: false, verbose: false },
});
```
