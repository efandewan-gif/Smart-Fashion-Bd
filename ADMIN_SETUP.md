# SMART FASHION BD Admin setup
1. Create a free Supabase project at https://supabase.com.
2. Open SQL Editor and run ../supabase/schema.sql.
3. In Authentication > Users, create your admin user. For a private admin dashboard, disable public sign-ups after creating your own account.
4. In Project Settings > API, copy the Project URL and anon/public key. Never use service_role key in the browser.
5. Open /mm/admin/index.html, enter URL + anon key, then sign in.
6. Keep admin/index.html private by using Supabase Auth and RLS. Only authenticated accounts can manage products/orders. Do not enable public order reads or unrestricted order inserts.
Important: storefront product sync and secure customer order submission require the next integration step (public active-product read and a server-side Edge Function for order creation). The existing WhatsApp checkout is unchanged.
