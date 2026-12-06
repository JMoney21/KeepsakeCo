# Keepsake & Co. v1.3
1. Create a Supabase project. Run setup.sql once in SQL Editor.
2. In Authentication > Users create your admin email/password user. Copy its UUID and run `insert into public.admins(user_id) values ('YOUR-UUID');` in SQL Editor.
3. Add NEXT_PUBLIC_SUPABASE_URL and NEXT_PUBLIC_SUPABASE_ANON_KEY to Vercel environment variables (use public anon/publishable key, never service role). Redeploy.
4. Visit /admin and sign in. Add products, select collection, price, description, upload photo, publish. Storefront collection cards open the matching catalog. Unpublished products are not publicly readable. Images are public; do not upload private customer files.
5. Locally: npm install, copy .env.example to .env.local and fill values, npm run dev.
Catalog starts empty. Ticket products retain the existing $3 holographic surcharge. Checkout is still disabled; no payment or shipping API integration. Deleted products' images remain in storage. Build and live Supabase integration have not been tested in this environment.

V2.0: Admin UI redesign only. Existing database schema and environment variables remain unchanged. Orders, Customers, Analytics and Settings are explicitly unimplemented.
