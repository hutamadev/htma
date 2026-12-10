# 0006 — Deploy to Cloudflare Workers via OpenNext

- **Status:** Accepted
- **Date:** 2026-10-03
- **Deciders:** user (repo owner) + agent
- **Supersedes:** —

## Context

Deployment moved from Vercel to Cloudflare Workers using OpenNext (commits `866a26b`, `38aafec`, `ad0d6fc`). `@vercel/analytics` was removed and `<Analytics/>` is no longer rendered. This move carries consequences for the build script layout, the Worker configuration, and the CI pipeline, which must be locked down so the same mistake does not happen again.

## Decision

- Dependencies: `@opennextjs/cloudflare@^1.20.7` and `wrangler@^4.146.0` (devDependencies). Package version 1.2.0.
- `build` = `next build --turbopack` (Node, output `.next`). The Worker artifact (`.open-next/`) is only produced by `preview`, `deploy`, `upload`, each of which runs `opennextjs-cloudflare build && opennextjs-cloudflare <cmd>`. **Never put `opennextjs-cloudflare build` in the `build` script**: OpenNext itself calls `bun run build` as its "Building Next.js app" step, so a `build` that calls OpenNext recurses without bound — 46 nested headers, zero `next build`, never finishes.
- `wrangler.jsonc`: `main` = `.open-next/worker.js`, `name` = `htma`, flags `nodejs_compat` + `global_fetch_strictly_public`, `keep_vars: true`, bindings `ASSETS`, `IMAGES`, `WORKER_SELF_REFERENCE`, the EmailJS public id in `previews.vars`, and two custom domains (apex + `www`).
- `open-next.config.ts` = `defineCloudflareConfig({})` without `incrementalCache`: there is no ISR, `revalidate`, or dynamic route, so an R2 binding is just dead weight — add it back together with the `r2_buckets` binding when ISR is introduced.
- `www.htma.my.id` redirects to the apex with **308** via `redirects()` in `next.config.ts`. The root rule (`source: '/'`) must be written separately: with only `source: '/:path*'` and destination `https://htma.my.id/:path*`, Next emits the Location verbatim for `/` and the root becomes a 404.
- CI = **GitHub Actions** (`.github/workflows/deploy.yml`), triggered by a push to `main` or `workflow_dispatch`: `bun install --frozen-lockfile`, quality gates, then `bun run deploy`. Workers Builds was abandoned after repeated `Initializing build environment` timeouts; if it is revived, its build command must be `npx opennextjs-cloudflare build` and the `NEXT_PUBLIC_EMAILJS_*` variables must be set at build time (`.env.local` is gitignored, `previews.vars` is runtime-only).
- A deploy turns off Worker settings that are not written in `wrangler.jsonc` — `workers_dev`, `preview_urls`, and `observability` must be made explicit or the active remote values get overwritten to off.

## Consequences

- `bunx wrangler deploy --dry-run` reports a Total Upload of 7099.57 KiB / gzip 1775.80 KiB, still under the free tier's 3 MiB compressed limit.
- Adding ISR or a dynamic route without `incrementalCache` + `r2_buckets` will fail; moving `opennextjs-cloudflare build` into `build` kills the deploy through unbounded recursion.
