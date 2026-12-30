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


-- Weekly outlooks with a day-by-day forecast (Monday to Friday).
create table if not exists public.weekly_market_views (
 id uuid primary key default gen_random_uuid(),
 week_start date not null,
 week_end date not null,
 index_name text not null,
 headline text not null,
 weekly_analysis text not null default '',
 daily_views jsonb not null default '[]'::jsonb,
 published boolean not null default true,
 created_at timestamptz not null default now(),
 constraint weekly_market_views_week_order check (week_end >= week_start),
 constraint weekly_market_views_days_array check (jsonb_typeof(daily_views) = 'array')
);
alter table public.weekly_market_views enable row level security;
drop policy if exists "Public can view published weekly outlooks" on public.weekly_market_views;
create policy "Public can view published weekly outlooks" on public.weekly_market_views for select to anon, authenticated using (published = true or public.is_market_admin());
drop policy if exists "Admins can insert weekly outlooks" on public.weekly_market_views;
create policy "Admins can insert weekly outlooks" on public.weekly_market_views for insert to authenticated with check (public.is_market_admin());
drop policy if exists "Admins can update weekly outlooks" on public.weekly_market_views;
create policy "Admins can update weekly outlooks" on public.weekly_market_views for update to authenticated using (public.is_market_admin()) with check (public.is_market_admin());
drop policy if exists "Admins can delete weekly outlooks" on public.weekly_market_views;
create policy "Admins can delete weekly outlooks" on public.weekly_market_views for delete to authenticated using (public.is_market_admin());
