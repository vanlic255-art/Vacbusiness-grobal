create extension if not exists pgcrypto;

create table if not exists public.ads (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 1 and 120),
  category text not null check (category in ('vehicles', 'property', 'electronics', 'wholesale', 'services', 'fashion')),
  country text not null check (country in ('TZ', 'KE', 'UG', 'RW', 'NG', 'GH', 'ZA', 'AE', 'CN', 'GB', 'EU', 'US')),
  city text not null check (char_length(city) between 1 and 120),
  price_usd numeric(14, 2) not null check (price_usd >= 0),
  seller text not null check (char_length(seller) between 1 and 120),
  phone text not null check (char_length(phone) between 1 and 40),
  featured boolean not null default false,
  sold boolean not null default false,
  photo_url text,
  description text not null check (char_length(description) between 1 and 4000),
  created_at timestamptz not null default now()
);

create index if not exists ads_created_at_idx on public.ads (created_at desc);
create index if not exists ads_owner_id_idx on public.ads (owner_id);

alter table public.ads enable row level security;
grant select on public.ads to anon, authenticated;
grant insert, update, delete on public.ads to authenticated;

drop policy if exists "Anyone can view listings" on public.ads;
create policy "Anyone can view listings"
  on public.ads for select
  using (true);

drop policy if exists "Signed-in users can create their own listings" on public.ads;
create policy "Signed-in users can create their own listings"
  on public.ads for insert to authenticated
  with check (auth.uid() = owner_id);

drop policy if exists "Owners can update their own listings" on public.ads;
create policy "Owners can update their own listings"
  on public.ads for update to authenticated
  using (auth.uid() = owner_id)
  with check (auth.uid() = owner_id);

drop policy if exists "Owners can delete their own listings" on public.ads;
create policy "Owners can delete their own listings"
  on public.ads for delete to authenticated
  using (auth.uid() = owner_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('ad-photos', 'ad-photos', true, 2097152, array['image/jpeg', 'image/png', 'image/webp', 'image/gif'])
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Anyone can view listing photos" on storage.objects;
create policy "Anyone can view listing photos"
  on storage.objects for select
  using (bucket_id = 'ad-photos');

drop policy if exists "Owners can upload listing photos" on storage.objects;
create policy "Owners can upload listing photos"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'ad-photos'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "Owners can replace listing photos" on storage.objects;
create policy "Owners can replace listing photos"
  on storage.objects for update to authenticated
  using (
    bucket_id = 'ad-photos'
    and (storage.foldername(name))[1] = auth.uid()::text
  )
  with check (
    bucket_id = 'ad-photos'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "Owners can delete listing photos" on storage.objects;
create policy "Owners can delete listing photos"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'ad-photos'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

notify pgrst, 'reload schema';
