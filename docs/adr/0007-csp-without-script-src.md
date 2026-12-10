# 0007 — CSP without script-src

- **Status:** Accepted
- **Date:** 2026-09-24
- **Deciders:** user (repo owner) + agent
- **Supersedes:** —

## Context

The site needs static security headers without additional infrastructure. A full CSP would block the inline `next-themes` script that applies the theme: the page renders, the theme never changes. The choice: a strict CSP that kills theming, or a minimal CSP that is safe for the current position.

## Decision

- The static headers are installed in `next.config.ts` (commit `4aa5eff`) through a `headers()` function that returns five headers for `/:path*`:
  - `X-Content-Type-Options: nosniff`
  - `X-Frame-Options: DENY`
  - `Referrer-Policy: strict-origin-when-cross-origin`
  - `Permissions-Policy` with camera, microphone, geolocation, and browsing-topics disabled
  - minimal CSP: `base-uri 'self'; form-action 'self'; frame-ancestors 'none'; object-src 'none'`
- The CSP deliberately has **no** `script-src` and **no** `style-src`. `script-src` without a nonce blocks the inline `next-themes` script, and the theme dies. This limit is written as a comment in `next.config.ts` so that nobody "completes" it with additional directives.
- Verification in one command: `curl -D - http://127.0.0.1:3000/` then read the five headers. The accepted risk recorded alongside: contact form without rate limiting — see ADR-0008.

## Consequences

- There is no `script-src` protection; XSS mitigation relies on React escaping.
- Raising the CSP to a nonce means touching `next.config.ts`, middleware, and the theme inline script all at once — not merely adding a directive; removing the headers means losing the clickjacking and sniffing protection that is free today.
