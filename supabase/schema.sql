-- SMART FASHION BD: Supabase schema and strict admin-only policies
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  name_bn text not null,
  category text not null,
  audience text not null,
  price numeric(12,2) not null check (price >= 0),
  image_url text not null,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  phone text not null,
  address text not null,
  items jsonb not null,
  total numeric(12,2) not null check (total >= 0),
  status text not null default 'pending' check (status in ('pending','confirmed','shipped','delivered','cancelled')),
  created_at timestamptz not null default now()
);
-- Only user IDs manually inserted by the project owner are admins.
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.admin_users enable row level security;
revoke all on public.products, public.orders, public.admin_users from anon, authenticated;
grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;
grant select, update on public.orders to authenticated;
grant select on public.admin_users to authenticated;
drop policy if exists "Public can read active products" on public.products;
drop policy if exists "Admins manage products" on public.products;
drop policy if exists "Public read active products" on public.products;
drop policy if exists "Admin read products" on public.products;
drop policy if exists "Admin insert products" on public.products;
drop policy if exists "Admin update products" on public.products;
drop policy if exists "Admin delete products" on public.products;
create policy "Public read active products" on public.products for select to anon, authenticated using (active = true);
create policy "Admin read products" on public.products for select to authenticated using (exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
create policy "Admin insert products" on public.products for insert to authenticated with check (exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
create policy "Admin update products" on public.products for update to authenticated using (exists (select 1 from public.admin_users a where a.user_id = (select auth.uid()))) with check (exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
create policy "Admin delete products" on public.products for delete to authenticated using (exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
drop policy if exists "Admins manage orders" on public.orders;
drop policy if exists "Admin read orders" on public.orders;
drop policy if exists "Admin update orders" on public.orders;
create policy "Admin read orders" on public.orders for select to authenticated using (exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
create policy "Admin update orders" on public.orders for update to authenticated using (exists (select 1 from public.admin_users a where a.user_id = (select auth.uid()))) with check (exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
drop policy if exists "Admin reads own admin record" on public.admin_users;
create policy "Admin reads own admin record" on public.admin_users for select to authenticated using (user_id = (select auth.uid()));
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('product-images','product-images',true,5242880,array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;
drop policy if exists "Public can view product images" on storage.objects;
drop policy if exists "Authenticated admins upload product images" on storage.objects;
drop policy if exists "Authenticated admins update product images" on storage.objects;
drop policy if exists "Authenticated admins delete product images" on storage.objects;
create policy "Public can view product images" on storage.objects for select to anon, authenticated using (bucket_id = 'product-images');
create policy "Authenticated admins upload product images" on storage.objects for insert to authenticated with check (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
create policy "Authenticated admins update product images" on storage.objects for update to authenticated using (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = (select auth.uid()))) with check (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
create policy "Authenticated admins delete product images" on storage.objects for delete to authenticated using (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = (select auth.uid())));
-- Do not add public order INSERT/SELECT policies. Customer checkout needs a validated server-side Edge Function.
