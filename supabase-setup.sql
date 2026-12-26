-- Tiệm Nhà Meo: tạo bảng dữ liệu và giới hạn quyền sửa cho một email quản trị.
-- THAY admin@example.com bên dưới bằng email bạn sẽ dùng để đăng nhập Supabase Auth.

create table if not exists public.site_data (
  id integer primary key check (id = 1),
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.site_data enable row level security;

drop policy if exists "Public can read site data" on public.site_data;
drop policy if exists "Authenticated admins can insert site data" on public.site_data;
drop policy if exists "Authenticated admins can update site data" on public.site_data;
drop policy if exists "Only site owner can insert site data" on public.site_data;
drop policy if exists "Only site owner can update site data" on public.site_data;

create policy "Public can read site data"
on public.site_data for select
to anon, authenticated
using (true);

create policy "Only site owner can insert site data"
on public.site_data for insert
to authenticated
with check ((auth.jwt() ->> 'email') = 'ebenabi885767@gmail.com'create policy "Only site owner can update site data"
on public.site_data for update
to authenticated
using ((auth.jwt() ->> 'email') = 'ebenabi885767@gmail.com')
with check ((auth.jwt() ->> 'email') = 'ebenabi885767@gmail.com');

grant select on public.site_data to anon, authenticated;
grant insert, update on public.site_data to authenticated;

insert into public.site_data (id, payload)
values (1, '{"title":"Tiệm Nhà Meo","sets":[],"sections":[],"categories":[],"occasions":[]}'::jsonb)
on conflict (id) do nothing;
