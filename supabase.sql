-- Tabla de racks guardados para el Constructor de vigas.
-- Pégalo en Supabase → SQL Editor → New query y presiona Run.

create table if not exists public.racks (
  key       text primary key,            -- "PASILLO|LADO|METRO", ej. "18|1|4"
  pasillo   text not null,
  lado      text not null,               -- 1, 2 o Cabecera
  metro     text not null,
  state     jsonb not null,              -- el dibujo completo del rack
  saved_at  timestamptz not null default now(),
  saved_by  text                         -- correo de quien lo guardó
);

-- Si la tabla ya existía (creada antes o desde el Table Editor), esto la completa:
-- agrega las columnas que falten y hace que "key" sea única (la app guarda reemplazando por key).
alter table public.racks add column if not exists key      text;
alter table public.racks add column if not exists pasillo  text;
alter table public.racks add column if not exists lado     text;
alter table public.racks add column if not exists metro    text;
alter table public.racks add column if not exists state    jsonb;
alter table public.racks add column if not exists saved_at timestamptz not null default now();
alter table public.racks add column if not exists saved_by text;
do $$
begin
  if not exists (
    select 1 from pg_index i
    join pg_attribute a on a.attrelid = i.indrelid and a.attnum = any(i.indkey)
    where i.indrelid = 'public.racks'::regclass and i.indisunique and i.indnatts = 1 and a.attname = 'key'
  ) then
    alter table public.racks add constraint racks_key_unique unique (key);
  end if;
end $$;

-- Solo las personas que inician sesión pueden leer, guardar y borrar.
alter table public.racks enable row level security;

drop policy if exists "leer racks" on public.racks;
drop policy if exists "crear racks" on public.racks;
drop policy if exists "editar racks" on public.racks;
drop policy if exists "borrar racks" on public.racks;

create policy "leer racks"   on public.racks for select to authenticated using (true);
create policy "crear racks"  on public.racks for insert to authenticated with check (true);
create policy "editar racks" on public.racks for update to authenticated using (true) with check (true);
create policy "borrar racks" on public.racks for delete to authenticated using (true);

-- Permisos de la tabla para quien inició sesión (las reglas de arriba deciden qué puede hacer).
-- Quien no inició sesión (anon) no recibe ningún permiso.
grant select, insert, update, delete on public.racks to authenticated;
revoke all on public.racks from anon;
