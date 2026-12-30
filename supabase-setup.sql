-- Existing tables are preserved. Run this once to enable chart uploads.
alter table public.market_views add column if not exists image_url text;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('market-charts', 'market-charts', true, 5242880, array['image/png','image/jpeg','image/webp'])
on conflict (id) do update set public = true, file_size_limit = 5242880, allowed_mime_types = array['image/png','image/jpeg','image/webp'];

drop policy if exists "Public can view market chart images" on storage.objects;
create policy "Public can view market chart images"
on storage.objects for select to anon, authenticated
using (bucket_id = 'market-charts');

drop policy if exists "Admins can upload market chart images" on storage.objects;
create policy "Admins can upload market chart images"
on storage.objects for insert to authenticated
with check (bucket_id = 'market-charts' and public.is_market_admin());

drop policy if exists "Admins can update market chart images" on storage.objects;
create policy "Admins can update market chart images"
on storage.objects for update to authenticated
using (bucket_id = 'market-charts' and public.is_market_admin())
with check (bucket_id = 'market-charts' and public.is_market_admin());

drop policy if exists "Admins can delete market chart images" on storage.objects;
create policy "Admins can delete market chart images"
on storage.objects for delete to authenticated
using (bucket_id = 'market-charts' and public.is_market_admin());
