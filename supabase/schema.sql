-- SMART FASHION BD: Supabase setup
-- Run in Supabase SQL Editor after creating a project.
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
alter table public.products enable row level security;
alter table public.orders enable row level security;
-- Public storefront can read active products only.
create policy "Public can read active products" on public.products for select using (active = true);
-- Authenticated admins can manage product catalog.
create policy "Admins manage products" on public.products for all to authenticated using (true) with check (true);
-- IMPORTANT: orders are not publicly readable. Authenticated admins can view/update them.
create policy "Admins manage orders" on public.orders for all to authenticated using (true) with check (true);
-- Customer order inserts are allowed only via an Edge Function using server-side validation.
-- Do NOT add an unrestricted public INSERT policy for orders.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('product-images','product-images',true,5242880,array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;
create policy "Public can view product images" on storage.objects for select using (bucket_id = 'product-images');
create policy "Authenticated admins upload product images" on storage.objects for insert to authenticated with check (bucket_id = 'product-images');
create policy "Authenticated admins update product images" on storage.objects for update to authenticated using (bucket_id = 'product-images') with check (bucket_id = 'product-images');
create policy "Authenticated admins delete product images" on storage.objects for delete to authenticated using (bucket_id = 'product-images');
