# FX WOLVER live deployment

This repository is the single source for the FX WOLVER website. The Worker build uses the checked-in source ZIP and overlays the live Supabase connection from `overrides/public/`.

## Cloudflare Workers Builds
Connect this repository (`avinashsolkar1-source/fx-wolver-traminal`) to Cloudflare Workers Builds and select branch `main`. Wrangler reads `wrangler.jsonc`; the build command extracts the source archive, applies the Supabase overlays, and publishes the Worker with static assets. The Worker name is `fx-wolver-journal` (matching the existing `fx-wolver-journal.fxwolver.workers.dev` hostname). and `workers_dev` is enabled.

A GitHub push triggers a Cloudflare deployment only if this repository is connected in Cloudflare Workers Builds. This repository does not contain Cloudflare credentials.

## Supabase project
The website is configured to use the new **FX WOLVER Journal** Supabase project:
- Project ref: `fcrecppoehnllmprnoxu`
- Project URL: `https://fcrecppoehnllmprnoxu.supabase.co`
- Browser config: `overrides/public/config.js`
- Only the publishable key belongs in browser code. Never put a service-role or secret key in frontend files.

The new project was initialized from the existing FX WOLVER Terminal application schema: public tables, row-level security policies, database functions, triggers, indexes, and the starter plan/settings rows. No existing user accounts or trading records were copied.

## Supabase Auth URL configuration
In the new FX WOLVER Journal Supabase Dashboard → Authentication → URL Configuration:
- Set Site URL to `https://fx-wolver-journal.fxwolver.workers.dev`.
- Add `https://fx-wolver-journal.fxwolver.workers.dev/auth/` to Redirect URLs.
- Keep email confirmation enabled.

The frontend uses email/password Supabase Auth. Google sign-in is not enabled until OAuth credentials are configured.

## Safety
Do not point this website at the separate FX WOLVER Terminal Supabase project, and do not place service-role credentials in the repository.
