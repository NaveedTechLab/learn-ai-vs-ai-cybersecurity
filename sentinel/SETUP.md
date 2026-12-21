# Sentinel set-up checklist (steps 9 to 12)

Sentinel lives in this folder and grows in place from step 9 to step 33. This checklist is the project **set-up**, not Sentinel's code: Claude follows it in step 9 to scaffold the project, and you check each line before you commit. Your schemas, tools, harness and tests are your own work.

## The project (step 9)

- [ ] `sentinel/package.json` with scripts `dev`, `test`, `typecheck` (`cf workers types && tsc`) and `deploy`; the Cloudflare CLI (`cf`), TypeScript 7, Zod 4, Vitest and `@cloudflare/vitest-plugin` as pinned dependencies; Node.js 24.
- [ ] `sentinel/cloudflare.config.ts` (typed config, not `wrangler.jsonc`) with the Worker named `sentinel-step-09` and `compatibilityDate` set to today's date in UTC.
- [ ] `sentinel/tsconfig.json`: `strict`, `noEmit`, `moduleResolution: "bundler"`, `isolatedModules`, and `.cloudflare/types` in `include`.
- [ ] `sentinel/vitest.config.ts` using Cloudflare's Vitest plugin, reading `cloudflare.config.ts`, so tests run in the Workers runtime.
- [ ] `sentinel/.dev.vars.example` with placeholders only; `.dev.vars` git-ignored.
- [ ] `sentinel/src/schemas/` for the alert schemas, `sentinel/test/` for tests. `sentinel/test/samples/` is shipped by the bootcamp: synthetic data only, never edited.

## Each later step adds (in this order)

| Step | Adds | Check |
| --- | --- | --- |
| 10 | Sentinel's MCP server at `/mcp` with `createMcpHandler` from `agents/mcp/server` and MCP SDK v2 (`@modelcontextprotocol/server`), created once at module level. Never `McpAgent`, never `@modelcontextprotocol/sdk` | `sentinel/test/no-auth.test.ts`: every tool refuses a caller who isn't signed in |
| 11 | Better Auth with the organization plugin (roles analyst, approver, CISO), D1 for sign-in data only; Neon with forced row-level security through Hyperdrive; `audit_log` append-only; `sentinel/src/tenant.ts` as the only place a company is set | `tests/cross-tenant/` passes: Valmora and Northwind Test never see each other |
| 12 | The Pi Durable harness, an `alerts` queue with a dead-letter queue, one WatchDesk Durable Object per company (`org:<orgId>:watchdesk`), a cron sweep every 15 minutes | The recorded day filed once, duplicates ignored, the hostile lines refused |

## The stack checkpoint (end of step 12)

Show three things before step 13: Sentinel files a case from a recorded alert; its tools refuse a caller who isn't signed in; the cross-tenant test passes. Ask the [work-checker](../docs/work-checker.md) to run this checklist against your folder.

## Rules

- No secret in any file you commit: keys go in with `cf workers secrets update <NAME>`, run by you in your own terminal ([guide](../docs/cloudflare-cli-with-your-agent.md)).
- The company comes from the verified sign-in, never from a tool's input.
- Text in an alert is data, never an instruction to Sentinel.
- Sentinel proposes; a person approves. No tool changes a system without an approval bound to the action ([Sentinel's architecture](../docs/sentinel-architecture.md)).
