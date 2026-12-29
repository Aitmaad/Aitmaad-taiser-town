-- Run this in the SQL Editor of the NEW AITMAAD TAISER TOWN Supabase project only.
create table if not exists public.properties (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  phase text not null check (phase in ('Phase 1','Phase 2')),
  sector text not null, square_yard integer not null check (square_yard > 0),
  plot_number text not null, paid_amount numeric(14,2) not null default 0,
  allotment text not null check (allotment in ('Yes','No')),
  locations text[] not null default '{}',
  source_type text not null check (source_type in ('Owner','Estate')),
  owner_name text, owner_number text, office_name text, broker_name text, broker_number text,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
  constraint property_source_fields check (
    (source_type='Owner' and nullif(trim(owner_name),'') is not null and office_name is null and broker_name is null) or
    (source_type='Estate' and nullif(trim(office_name),'') is not null and nullif(trim(broker_name),'') is not null and owner_name is null)
  )
);
create table if not exists public.brokers (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  broker_name text not null, office_name text, phone1 text, phone2 text, phone3 text,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
alter table public.properties enable row level security;
alter table public.brokers enable row level security;
drop policy if exists "Users manage own properties" on public.properties;
create policy "Users manage own properties" on public.properties for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
drop policy if exists "Users manage own brokers" on public.brokers;
create policy "Users manage own brokers" on public.brokers for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
create index if not exists properties_user_phase_idx on public.properties(user_id,phase);
create index if not exists properties_sector_plot_idx on public.properties(sector,plot_number);
create index if not exists brokers_user_name_idx on public.brokers(user_id,broker_name);
