-- Money Check: each signed-in person's entries and plan.
-- Rows belong to one account; nobody else can read or change them.

-- One row per month: items is that month's list of entries
-- ({ id, d: 'YYYY-MM-DD', desc, amt: + money in / - money out, cat, src }).
create table public.money_months (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  ym text not null check (ym ~ '^\d{4}-\d{2}$'),
  items jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, ym)
);

-- The plan: bills, savings %, goals, budgets, learned categories.
create table public.money_settings (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  doc jsonb not null,
  updated_at timestamptz not null default now()
);

create function public.money_touch() returns trigger
language plpgsql set search_path = ''
as $$ begin new.updated_at := now(); return new; end $$;

create trigger touch before update on public.money_months for each row execute function public.money_touch();
create trigger touch before update on public.money_settings for each row execute function public.money_touch();

alter table public.money_months enable row level security;
alter table public.money_settings enable row level security;

create policy "own rows" on public.money_months
  for all to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "own rows" on public.money_settings
  for all to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

revoke all on public.money_months, public.money_settings from anon;
grant select, insert, update, delete on public.money_months, public.money_settings to authenticated;
