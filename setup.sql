-- Guess Me If You Can : Supabase setup
-- Paste all of this into Supabase > SQL Editor > New query, then press Run.
-- Safe to run again: it only adds what's missing.

-- 1. Table: one row per uploaded photo
create table if not exists public.photos (
  id         uuid primary key default gen_random_uuid(),
  room       text not null check (room ~ '^[A-Z0-9]{6}$'),
  name       text not null check (char_length(name) between 1 and 20),
  path       text not null check (char_length(path) < 200),
  created_at timestamptz not null default now()
);
create index if not exists photos_room_idx on public.photos (room);

-- Theme of the round, an optional hint, and the secret answer (Occasion only)
alter table public.photos add column if not exists theme  text not null default 'throwback';
alter table public.photos add column if not exists hint   text not null default '';
alter table public.photos add column if not exists answer text not null default '';
alter table public.photos drop constraint if exists photos_theme_check;
-- Built-in rounds (throwback, costume, occasion, item) or a host's custom round id (custom-xxxx)
alter table public.photos add constraint photos_theme_check check (theme ~ '^[a-z0-9-]{1,24}$');
alter table public.photos drop constraint if exists photos_hint_check;
alter table public.photos add constraint photos_hint_check check (char_length(hint) <= 80 and char_length(answer) <= 80);

alter table public.photos enable row level security;

-- Guests (the public "anon" role) may only add rows: no reading, changing or deleting the table directly
revoke all on public.photos from anon, authenticated;
grant insert on public.photos to anon;

-- Guests may add a photo row. Nobody can list the table directly,
-- so one party can't browse another party's photos.
drop policy if exists "guests add photos" on public.photos;
create policy "guests add photos" on public.photos
  for insert to anon with check (true);

-- Read one party's photos, only if you know its 6-letter room code
create or replace function public.room_photos(r text)
returns setof public.photos
language sql security definer set search_path = public as $$
  select * from public.photos where room = r order by created_at;
$$;

-- Remove one photo row (host), only with the matching room code
create or replace function public.remove_photo(pid uuid, r text)
returns text
language sql security definer set search_path = public as $$
  delete from public.photos where id = pid and room = r returning path;
$$;

revoke all on function public.room_photos(text) from public;
revoke all on function public.remove_photo(uuid, text) from public;
grant execute on function public.room_photos(text) to anon;
grant execute on function public.remove_photo(uuid, text) to anon;

-- 2. Storage bucket for the photos: JPEG only, max 5 MB each.
-- Public means a photo opens from its link; links contain a random id and are never listed.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('baby-photos', 'baby-photos', true, 5242880, array['image/jpeg'])
on conflict (id) do update
  set public = true, file_size_limit = 5242880, allowed_mime_types = array['image/jpeg'];

drop policy if exists "guests upload baby photos" on storage.objects;
create policy "guests upload baby photos" on storage.objects
  for insert to anon with check (bucket_id = 'baby-photos');

-- A request may see and delete files only inside its own party's folder, named by
-- the x-party header the app sends. Without the right code, the bucket can't be browsed.
drop policy if exists "party sees own files" on storage.objects;
create policy "party sees own files" on storage.objects
  for select to anon using (
    bucket_id = 'baby-photos'
    and (storage.foldername(name))[1] = coalesce(current_setting('request.headers', true)::json->>'x-party', '-')
  );

drop policy if exists "host removes baby photos" on storage.objects;
create policy "host removes baby photos" on storage.objects
  for delete to anon using (
    bucket_id = 'baby-photos'
    and (storage.foldername(name))[1] = coalesce(current_setting('request.headers', true)::json->>'x-party', '-')
  );

-- Rounds the host picked for a party (built-in ids and custom rounds)

create table if not exists public.parties (
  room       text primary key check (room ~ '^[A-Z0-9]{6}$'),
  rounds     jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.parties enable row level security;
revoke all on public.parties from anon, authenticated;

create or replace function public.get_party(r text) returns jsonb
language sql stable security definer set search_path = public as $$
  select rounds from public.parties where room = r
$$;

create or replace function public.set_party(r text, x jsonb) returns void
language plpgsql security definer set search_path = public as $$
begin
  if r !~ '^[A-Z0-9]{6}$' then raise exception 'bad room'; end if;
  if jsonb_typeof(x) <> 'array' or jsonb_array_length(x) > 40 or char_length(x::text) > 16000 then
    raise exception 'bad rounds';
  end if;
  insert into public.parties(room, rounds, updated_at) values (r, x, now())
  on conflict (room) do update set rounds = excluded.rounds, updated_at = now();
end $$;

create or replace function public.clear_party(r text) returns void
language sql security definer set search_path = public as $$
  delete from public.parties where room = r
$$;

revoke execute on function public.get_party(text), public.set_party(text, jsonb), public.clear_party(text) from public;
grant execute on function public.get_party(text), public.set_party(text, jsonb), public.clear_party(text) to anon;
