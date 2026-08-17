-- Svenska Ord cloud sync schema
-- Run this once in Supabase SQL Editor.

create table if not exists public.user_vocab (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_vocab enable row level security;

drop policy if exists "Users can read own vocab" on public.user_vocab;
create policy "Users can read own vocab"
on public.user_vocab
for select
to authenticated
using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert own vocab" on public.user_vocab;
create policy "Users can insert own vocab"
on public.user_vocab
for insert
to authenticated
with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update own vocab" on public.user_vocab;
create policy "Users can update own vocab"
on public.user_vocab
for update
to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

grant select, insert, update on public.user_vocab to authenticated;
