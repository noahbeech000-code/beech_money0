-- Run once in Supabase: SQL Editor -> New query -> paste -> Run.

-- 1. Allow the developer plan and store billing details.
alter table public.profiles drop constraint if exists profiles_tier_check;
alter table public.profiles add constraint profiles_tier_check check (tier in ('free','plus','max','dev'));
alter table public.profiles
  add column if not exists cancel_at_period_end boolean not null default false,
  add column if not exists current_period_end timestamptz;

-- 2. Only the server (Stripe webhook) may change a plan. Signed-in users can only read their own row.
revoke insert, update, delete on public.profiles from anon, authenticated;
grant select on public.profiles to authenticated;

-- 3. (Optional) give yourself full developer access for testing. Put your sign-in email in the quotes.
-- update public.profiles set tier = 'dev' where id = (select id from auth.users where email = 'YOUR-EMAIL-HERE');
