-- Kékéli community data model. Apply in Supabase SQL Editor or with Supabase CLI.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  role text not null default 'member' check (role in ('member', 'admin')),
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  title text not null check (length(trim(title)) between 2 and 160),
  description text not null default '',
  starts_at timestamptz not null,
  venue text not null default '',
  status text not null default 'draft' check (status in ('draft', 'published')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.songs (
  id uuid primary key default gen_random_uuid(),
  title text not null check (length(trim(title)) between 1 and 180),
  artist text not null default '',
  category text not null default '',
  lyrics text not null default '',
  status text not null default 'draft' check (status in ('draft', 'published')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.event_rsvps (
  id uuid primary key default gen_random_uuid(),
  event_id uuid not null references public.events(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  response text not null check (response in ('attending', 'maybe', 'not_attending')),
  created_at timestamptz not null default now(),
  unique (event_id, user_id)
);

create or replace function public.is_active_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = (select auth.uid()) and role = 'admin' and active = true
  );
$$;

create or replace function public.create_member_profile()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'display_name', ''))
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created_profile on auth.users;
create trigger on_auth_user_created_profile
  after insert on auth.users
  for each row execute function public.create_member_profile();

alter table public.profiles enable row level security;
alter table public.events enable row level security;
alter table public.songs enable row level security;
alter table public.event_rsvps enable row level security;

drop policy if exists "Users read own profile" on public.profiles;
create policy "Users read own profile" on public.profiles for select to authenticated
  using (id = (select auth.uid()) or (select public.is_active_admin()));
drop policy if exists "Admins update profiles" on public.profiles;
create policy "Admins update profiles" on public.profiles for update to authenticated
  using ((select public.is_active_admin())) with check ((select public.is_active_admin()));

drop policy if exists "Public read published events" on public.events;
create policy "Public read published events" on public.events for select to anon, authenticated
  using (status = 'published' or (select public.is_active_admin()));
drop policy if exists "Admins manage events" on public.events;
create policy "Admins manage events" on public.events for all to authenticated
  using ((select public.is_active_admin())) with check ((select public.is_active_admin()));

drop policy if exists "Public read published songs" on public.songs;
create policy "Public read published songs" on public.songs for select to anon, authenticated
  using (status = 'published' or (select public.is_active_admin()));
drop policy if exists "Admins manage songs" on public.songs;
create policy "Admins manage songs" on public.songs for all to authenticated
  using ((select public.is_active_admin())) with check ((select public.is_active_admin()));

drop policy if exists "Members read own RSVPs" on public.event_rsvps;
create policy "Members read own RSVPs" on public.event_rsvps for select to authenticated
  using (user_id = (select auth.uid()) or (select public.is_active_admin()));
drop policy if exists "Members create own RSVPs" on public.event_rsvps;
create policy "Members create own RSVPs" on public.event_rsvps for insert to authenticated
  with check (user_id = (select auth.uid()) and exists (
    select 1 from public.profiles where id = (select auth.uid()) and active = true
  ) and exists (
    select 1 from public.events where id = event_id and status = 'published'
  ));
drop policy if exists "Members update own RSVPs" on public.event_rsvps;
create policy "Members update own RSVPs" on public.event_rsvps for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()) and exists (
    select 1 from public.profiles where id = (select auth.uid()) and active = true
  ));
drop policy if exists "Members delete own RSVPs" on public.event_rsvps;
create policy "Members delete own RSVPs" on public.event_rsvps for delete to authenticated
  using (user_id = (select auth.uid()));

grant usage on schema public to anon, authenticated;
grant select on public.events, public.songs to anon, authenticated;
grant select, update on public.profiles to authenticated;
grant select, insert, update, delete on public.events, public.songs to authenticated;
grant select, insert, update, delete on public.event_rsvps to authenticated;

-- Promote a trusted first administrator manually after their account exists:
-- update public.profiles set role = 'admin' where id = (select id from auth.users where email = 'admin@example.org');
