# Lal Enterprises — E-commerce Website

Full-stack e-commerce site for Lal Enterprises (ketchup, mayonnaise, sauces, spices, snacks, beverages). Built with Next.js 15 (App Router), Supabase (Postgres + Storage + Auth), and Tailwind CSS.

## Features

- Product grid with category filters and an on-offer section
- Product detail pages with image gallery, pack-size selection, **Add to Cart** and **Buy Now**
- Persistent cart (localStorage) with quantity controls
- Checkout via WhatsApp — builds an order message and opens `wa.me` with the customer's cart
- Admin dashboard (Supabase-auth protected) to add/edit/delete products, manage stock, toggle visibility, and upload images

## Setup

1. **Install dependencies**
   ```
   npm install
   ```

2. **Create a Supabase project** at [supabase.com](https://supabase.com), then:
   - Go to **SQL Editor** and run `supabase/schema.sql` (creates tables + RLS policies)
   - Optionally run `supabase/seed.sql` for demo products
   - Go to **Storage** → create a **public** bucket named `product-images`
   - Then run the 3 storage policy statements commented at the bottom of `schema.sql`
   - Go to **Authentication → Users** → add an admin user (email + password) — this is what you'll use to log in at `/admin/login`

3. **Environment variables**
   ```
   cp .env.local.example .env.local
   ```
   Fill in:
   - `NEXT_PUBLIC_SUPABASE_URL` / `NEXT_PUBLIC_SUPABASE_ANON_KEY` — from Supabase Dashboard → Settings → API
   - `NEXT_PUBLIC_WHATSAPP_NUMBER` — the business WhatsApp number (country code, no `+`, no spaces, e.g. `919876543210`)

4. **Run locally**
   ```
   npm run dev
   ```
   Visit http://localhost:3000 — store front. Visit http://localhost:3000/admin to manage products.

## Deployment (Cloudflare Pages)

```
npm run pages:build
```
Then deploy the `.open-next/assets` folder via Wrangler or the Cloudflare Pages dashboard. Set the same environment variables in the Pages project settings.

## Still needs before going live

- Real WhatsApp business number in `.env.local` / hosting env vars
- Real product photos (replace the picsum.photos seed images) uploaded via the admin dashboard
- Business branding: logo, FSSAI license number, and any legally required disclosures for a food business in your state
- A real Supabase project (the example uses placeholder credentials)
