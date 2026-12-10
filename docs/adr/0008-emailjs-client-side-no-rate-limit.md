# 0008 — EmailJS client-side without rate limiting

- **Status:** Accepted
- **Date:** 2026-09-24
- **Deciders:** user (repo owner) + agent
- **Supersedes:** —

## Context

The contact form must send email from a static site on Cloudflare Workers without adding a server route, a database, or an additional store. The EmailJS endpoint is called directly from the browser with a public key, so client-side throttling does not bind an attacker.

## Decision

- The form sends directly from the browser to `https://api.emailjs.com/api/v1.0/email/send` with the public key. There is no server route in between.
- Rate limiting was weighed and **deliberately not installed**. The reasons recorded at the time: client-side throttling does not bind an attacker; real mitigation needs a server route plus KV or an edge store. It gets added only if spam actually shows up in production.
- Validation lives in `src/utils/contact-schema.ts` as a Zod contract (`contactSchema` + `export type ContactFormValues`). Every field: `trim()` → `min(1, '… is required')` → `max(...)`: name 80, email 254, subject 120, message 2000. The length caps keep the payload to the public template endpoint from ballooning.
- Email is validated with `.pipe(z.email({ message }))`, not `.email()`. Zod 4.6.5 marks `z.string().email()` as deprecated; the `pipe` form is used because `z.email()` is a format check, so `z.email().trim()` would run `trim()` after the format check and reject input containing spaces.
- The form component is loaded via `next/dynamic(..., { ssr: false })` in `src/modules/contact-page/contact-form-lazy.tsx`. Measured reason: zod + react-hook-form + emailjs form a chunk of 476 K raw / 113.4 KiB transfer on the `/contact` critical path for a widget below the fold. After the split, `/contact` dropped from 121 kB to 12.1 kB of route JS, First Load 311 → 202 kB, and the median mobile Lighthouse from 88 to 92.
- `ssr: false` is mandatory: without it the chunk still rides the initial bundle and nothing is saved. Accepted consequence: the form is not in the SSR HTML (it is in fact fully JS-driven).
- The `NEXT_PUBLIC_EMAILJS_*` values are public and remain in the browser bundle; they are inlined at build time, so CI must set them (`.env.local` is gitignored and `previews.vars` in `wrangler.jsonc` only applies at runtime).

## Consequences

- Anyone can call the EmailJS endpoint with that public key; the quota and the inbox are open to abuse until a server route + KV is built. The next step if spam shows up is not "add a debounce on the client", but a server route + store.
- `ssr: false` makes the form invisible to crawlers and leaves it without a no-JS fallback; reverting it puts the chunk weight back on the `/contact` route.
- CI must set `NEXT_PUBLIC_EMAILJS_*`; those values are inlined at build time, so forgetting to set them means empty values ride along into the browser bundle.
