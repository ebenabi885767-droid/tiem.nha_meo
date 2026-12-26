create table if not exists public.site_data (
  id integer primary key check (id = 1),
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.site_data enable row level security;

drop policy if exists "Public can read site data" on public.site_data;
create policy "Public can read site data"
on public.site_data for select
to anon, authenticated
using (true);

drop policy if exists "Authenticated admins can insert site data" on public.site_data;
create policy "Authenticated admins can insert site data"
on public.site_data for insert
to authenticated
with check (true);

drop policy if exists "Authenticated admins can update site data" on public.site_data;
create policy "Authenticated admins can update site data"
on public.site_data for update
to authenticated
using (true)
with check (true);

grant select on public.site_data to anon, authenticated;
grant insert, update on public.site_data to authenticated;

-- Create an initial empty row. Import your existing website JSON after logging in.
insert into public.site_data (id, payload)
values (1, '{"title":"Tiệm Nhà Meo","sets":[],"sections":[],"categories":[],"occasions":[]}'::jsonb)
on conflict (id) do nothing;
