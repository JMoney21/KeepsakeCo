create table public.admins (user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.admins enable row level security;
create function public.is_admin() returns boolean language sql stable security definer set search_path = '' as $$ select exists(select 1 from public.admins where user_id=auth.uid()) $$;
revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;
create table public.products (id uuid primary key default gen_random_uuid(), name text not null, description text not null default '', category integer not null check(category between 0 and 6), price numeric(10,2) not null check(price>0), image_url text not null default '', active boolean not null default false);
alter table public.products enable row level security;
create policy "Public catalog" on public.products for select to anon, authenticated using (active or public.is_admin());
create policy "Admin manages catalog" on public.products for all to authenticated using (public.is_admin()) with check (public.is_admin());
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values ('product-images','product-images',true,5000000,array['image/jpeg','image/png','image/webp']);
create policy "Admin uploads" on storage.objects for insert to authenticated with check(bucket_id='product-images' and public.is_admin());
-- After creating your user in Authentication > Users, run separately:
-- insert into public.admins(user_id) values ('YOUR-AUTH-USER-UUID');
