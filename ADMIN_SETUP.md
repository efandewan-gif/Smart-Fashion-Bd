# SMART FASHION BD Admin setup

The admin dashboard is at: https://efandewan-gif.github.io/Smart-Fashion-Bd/mm/admin/

## One-time setup
1. Create a Supabase project at https://supabase.com.
2. In Supabase SQL Editor, run the complete file `supabase/schema.sql`.
3. In Authentication > Users, create your own user with your email and a strong password. Disable public sign-ups.
4. Copy that user's UUID from Authentication > Users.
5. In SQL Editor run: `insert into public.admin_users(user_id) values ('PASTE-USER-UUID-HERE');` Replace the placeholder with your UUID.
6. In Project Settings > API, copy the Project URL and anon/publishable key. Never use a service_role or secret key in the browser.
7. Open the Admin URL, enter Project URL and anon/publishable key, then sign in with the account you created.

## Included
- Admin-only product create, edit, delete and image upload.
- Admin-only order viewing and status updates.
- RLS checks against the manually maintained `admin_users` table. Being merely signed in does not grant admin access.

## Important limitations
- The storefront still uses its existing sample product list; it has not yet been connected to live Supabase products.
- Existing WhatsApp checkout is unchanged. Secure customer order intake requires a server-side Edge Function; do not expose public order reads or unrestricted public order inserts.
