-- Run in Supabase SQL editor. Create owner in Authentication > Users first.
create table if not exists public.owners (id uuid primary key references auth.users(id) on delete cascade);
alter table public.owners enable row level security;
create policy "owner reads own membership" on public.owners for select to authenticated using (id=auth.uid());
create table if not exists public.site_content (id integer primary key check(id=1), content jsonb not null);
alter table public.site_content enable row level security;
create policy "public published content" on public.site_content for select to anon, authenticated using (true);
create policy "owner writes" on public.site_content for all to authenticated using (exists(select 1 from public.owners where id=auth.uid())) with check (exists(select 1 from public.owners where id=auth.uid()));
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values ('cafe-photos','cafe-photos',true,5242880,array['image/jpeg','image/png','image/webp']) on conflict(id) do nothing;
create policy "owner uploads" on storage.objects for insert to authenticated with check (bucket_id='cafe-photos' and exists(select 1 from public.owners where id=auth.uid()));
-- Replace UUID below with the owner user ID, then run separately:
-- insert into public.owners(id) values ('OWNER-UUID');
