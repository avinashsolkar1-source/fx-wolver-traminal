# FX WOLVER live deployment

This repository is the single source for the FX WOLVER website. The Worker build uses the checked-in source ZIP and overlays the live Supabase connection from `overrides/public/`.

## Cloudflare Workers Builds
Connect this repository (`avinashsolkar1-source/fx-wolver-traminal`) to Cloudflare Workers Builds and select branch `main`. Wrangler reads `wrangler.jsonc`; the build command extracts the source archive, applies the Supabase overlays, and publishes the Worker with static assets. The Worker name is `fx-wolver-traminal` and `workers_dev` is enabled.

A GitHub push triggers a Cloudflare deployment only if this repository is connected in Cloudflare Workers Builds. This repository does not contain Cloudflare credentials.

## Supabase project
The website is configured to use the existing **FX WOLVER Journal** Supabase project:
- Project ref: `msqhlehnzifgirzdpnvq`
- Project URL: `https://msqhlehnzifgirzdpnvq.supabase.co`
- Browser config: `overrides/public/config.js`
- Only the publishable key belongs in browser code. Never put a service-role or secret key in frontend files.

## Supabase Auth URL configuration
After the first Cloudflare deployment, copy the exact `workers.dev` URL shown by Cloudflare. In the FX WOLVER Journal Supabase Dashboard → Authentication → URL Configuration:
- Set Site URL to that exact HTTPS origin.
- Add the exact callback URL `https://YOUR-WORKER-URL/auth/` to Redirect URLs.
- Keep email confirmation enabled.

The frontend uses email/password Supabase Auth. Google sign-in is not enabled until OAuth credentials are configured.

## Safety
The FX WOLVER Journal database already contains the journal application tables and auth profile triggers. Do not point this website at the separate FX WOLVER Terminal Supabase project, and do not place service-role credentials in the repository.
