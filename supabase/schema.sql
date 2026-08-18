-- ============================================================
-- Lal Enterprises — Supabase Schema
-- Run this in: Supabase Dashboard > SQL Editor > New Query
-- ============================================================

create extension if not exists "pgcrypto";

-- Products table
create table if not exists products (
  id                uuid primary key default gen_random_uuid(),
  name              text not null,
  description       text,
  price             numeric(10,2) not null,
  offer_price       numeric(10,2),
  offer_percentage  int,
  stock             int not null default 0,
  pack_sizes        text[] not null default '{}',
  category          text,
  is_active         boolean not null default true,
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null default now()
);

-- Product images table
create table if not exists product_images (
  id           uuid primary key default gen_random_uuid(),
  product_id   uuid not null references products(id) on delete cascade,
  image_url    text not null,
  is_primary   boolean not null default false,
  sort_order   int not null default 0,
  created_at   timestamptz not null default now()
);

create index if not exists idx_product_images_product_id on product_images(product_id);
create index if not exists idx_products_category on products(category);

-- Auto-update updated_at on products
create or replace function set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

drop trigger if exists trg_products_updated_at on products;
create trigger trg_products_updated_at
  before update on products
  for each row execute function set_updated_at();

-- ============================================================
-- Row Level Security
-- ============================================================
alter table products enable row level security;
alter table product_images enable row level security;

-- Public (anon) can read only active products
create policy "public_read_active_products"
  on products for select
  using (is_active = true);

-- Logged-in admin has full access (select/insert/update/delete)
create policy "admin_all_products"
  on products for all
  to authenticated
  using (true)
  with check (true);

-- Public can read all product images (visibility is controlled via the parent product)
create policy "public_read_product_images"
  on product_images for select
  using (true);

-- Logged-in admin has full access to images
create policy "admin_all_product_images"
  on product_images for all
  to authenticated
  using (true)
  with check (true);

-- ============================================================
-- Storage bucket (create via Dashboard, policies via SQL below)
-- ============================================================
-- Go to Supabase Dashboard > Storage > Create Bucket
-- Name: product-images
-- Public bucket: YES (toggle on)
-- Then run:

-- INSERT policy for authenticated users:
-- CREATE POLICY "admin_upload_images"
--   ON storage.objects FOR INSERT
--   TO authenticated
--   WITH CHECK (bucket_id = 'product-images');

-- SELECT policy for everyone:
-- CREATE POLICY "public_read_images"
--   ON storage.objects FOR SELECT
--   USING (bucket_id = 'product-images');

-- DELETE policy for authenticated users:
-- CREATE POLICY "admin_delete_images"
--   ON storage.objects FOR DELETE
--   TO authenticated
--   USING (bucket_id = 'product-images');
