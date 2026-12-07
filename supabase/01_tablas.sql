-- Paso 1: crea las tablas y las reglas para que cada usuario vea y edite solo lo suyo.
-- Se corre una sola vez, en Supabase > SQL Editor.

create table if not exists public.gastos (
  id          text primary key,
  user_id     uuid not null default auth.uid() references auth.users (id) on delete cascade,
  descripcion text,
  cat         text not null,
  monto       numeric(14, 2) not null check (monto > 0),
  cuotas      integer not null default 1 check (cuotas between 1 and 24),
  moneda      text not null default 'ARS' check (moneda in ('ARS', 'USD')),
  plan_z      boolean not null default false,
  fecha       date,
  primer      text not null check (primer ~ '^\d{4}-\d{2}$'),  -- resumen de la primera cuota, año-mes
  nota        text,
  creado      bigint not null default (extract(epoch from now()) * 1000)::bigint
);

create index if not exists gastos_user_id_idx on public.gastos (user_id);

create table if not exists public.config (
  user_id uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  limite  numeric(14, 2) not null default 850000,
  extra   numeric(14, 2) not null default 900000,
  cierre  integer not null default 27 check (cierre between 1 and 31)
);

alter table public.gastos enable row level security;
alter table public.config enable row level security;

drop policy if exists "gastos propios" on public.gastos;
create policy "gastos propios" on public.gastos
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "config propia" on public.config;
create policy "config propia" on public.config
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));
