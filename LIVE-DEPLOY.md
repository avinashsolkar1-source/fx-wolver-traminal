# FX WOLVER live deployment

This repository is the single source for the FX WOLVER terminal. The Worker build uses the checked-in source ZIP and overlays the live Supabase connection from `overrides/public/`.

## Cloudflare Workers Builds
Connect this repository (`avinashsolkar1-source/fx-wolver-traminal`) to Cloudflare Workers Builds and select branch `main`. Wrangler reads `wrangler.jsonc`; the build command extracts the source archive, applies the Supabase overlays, and publishes the Worker with static assets. The Worker name is `fx-wolver-traminal` and `workers_dev` is enabled.

A GitHub push triggers a Cloudflare deployment only if this repository is connected in Cloudflare Workers Builds. This repository does not contain Cloudflare credentials.

## Supabase Auth URL configuration
After the first Cloudflare deployment, copy the exact `workers.dev` URL shown by Cloudflare. In Supabase Dashboard → Authentication → URL Configuration:
- Set Site URL to that exact HTTPS origin.
- Add the exact callback URL `https://YOUR-WORKER-URL/auth/` to Redirect URLs.
- Keep email confirmation enabled.

The frontend uses email/password Supabase Auth. Google sign-in is not enabled until OAuth credentials are configured.

## Owner account
The verified email `avinashsolkar1@gmail.com` is promoted to the `admin` role by the database trigger in `supabase/migrations/20261208150000_bootstrap_verified_owner_email.sql`. The owner must sign up and confirm that email first. No password or OTP is stored in this repository.

## Safety
The browser config contains only the Supabase publishable key. Never put a Supabase service-role or secret key in frontend files. The old `fxwolver` Supabase project is not used by this deployment.
