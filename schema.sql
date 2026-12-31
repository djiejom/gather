-- Run this entire script in Supabase: SQL Editor -> New query -> Run.
create table if not exists public.recipes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  category text not null default 'Other',
  prep_time text,
  cook_time text,
  servings text,
  ingredients text,
  instructions text,
  notes text,
  source_url text,
  image_url text,
  is_favorite boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.recipes enable row level security;

drop policy if exists "Users can read their own recipes" on public.recipes;
create policy "Users can read their own recipes" on public.recipes
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "Users can add their own recipes" on public.recipes;
create policy "Users can add their own recipes" on public.recipes
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "Users can update their own recipes" on public.recipes;
create policy "Users can update their own recipes" on public.recipes
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own recipes" on public.recipes;
create policy "Users can delete their own recipes" on public.recipes
  for delete to authenticated using (auth.uid() = user_id);

create index if not exists recipes_user_created_idx on public.recipes(user_id, created_at desc);
