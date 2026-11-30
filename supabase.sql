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
