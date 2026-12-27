-- Metamorfosis Estética: ejecutar completo en Supabase > SQL Editor
create extension if not exists btree_gist;

create table bookings (
  id text primary key,
  day text not null,            -- AAAA-MM-DD
  time text not null,           -- HH:MM
  dur int not null default 30,  -- minutos
  start_min int not null,
  end_min int not null,
  data jsonb not null default '{}',   -- nombre, celular, servicio, precio, estado...
  created_at timestamptz default now(),
  -- impide que dos turnos se superpongan el mismo día
  constraint sin_solapes exclude using gist (day with =, int4range(start_min, end_min) with &&)
);
create table services (id text primary key, data jsonb not null);
create table blocks   (id text primary key, data jsonb not null);
create table config   (id text primary key, data jsonb not null);

alter table bookings enable row level security;
alter table services enable row level security;
alter table blocks   enable row level security;
alter table config   enable row level security;

-- Clientes (anónimos): solo pueden crear un turno pendiente. No pueden leer datos personales.
create policy "cliente reserva" on bookings for insert to anon
  with check (data->>'st' = 'p' and day >= (current_date - 1)::text);
-- Administración (usuario autenticado): acceso total
create policy "admin bookings" on bookings for all to authenticated using (true) with check (true);

-- Servicios, bloqueos y horarios: los clientes solo leen
create policy "leer services" on services for select to anon, authenticated using (true);
create policy "leer blocks"   on blocks   for select to anon, authenticated using (true);
create policy "leer config"   on config   for select to anon, authenticated using (true);
create policy "admin services" on services for all to authenticated using (true) with check (true);
create policy "admin blocks"   on blocks   for all to authenticated using (true) with check (true);
create policy "admin config"   on config   for all to authenticated using (true) with check (true);

-- Vista pública con solo los horarios ocupados (sin nombres ni teléfonos)
create view ocupados as select id, day, time, dur from bookings;

grant insert on bookings to anon;
grant select on services, blocks, config to anon;
grant select on ocupados to anon, authenticated;
grant all on bookings, services, blocks, config to authenticated;

-- Fotos de los servicios
insert into storage.buckets (id, name, public) values ('servicios', 'servicios', true) on conflict do nothing;
create policy "admin fotos" on storage.objects for all to authenticated
  using (bucket_id = 'servicios') with check (bucket_id = 'servicios');
