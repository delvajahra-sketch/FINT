-- Jalankan seluruh SQL ini di Supabase Dashboard > SQL Editor.
create table if not exists public.fintech_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  borrowers jsonb not null default '[]'::jsonb,
  settings jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.fintech_user_data enable row level security;

drop policy if exists "Users can read own fintech data" on public.fintech_user_data;
create policy "Users can read own fintech data"
on public.fintech_user_data for select
to authenticated using (auth.uid() = user_id);

drop policy if exists "Users can insert own fintech data" on public.fintech_user_data;
create policy "Users can insert own fintech data"
on public.fintech_user_data for insert
to authenticated with check (auth.uid() = user_id);

drop policy if exists "Users can update own fintech data" on public.fintech_user_data;
create policy "Users can update own fintech data"
on public.fintech_user_data for update
to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
