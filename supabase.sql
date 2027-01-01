-- Ek Safar Ticket Booking database schema
create extension if not exists pgcrypto;
create table if not exists public.movie_settings (
 id integer primary key default 1 check (id=1),
 movie_title text not null default 'Ek Safar',
 tagline text not null default 'એક સફર, અનેક લાગણીઓ',
 poster_url text not null default '',
 venue text not null default 'તમારું સિનેમા / સ્થળ',
 show_date text not null default '2027-01-10',
 show_time text not null default '18:30',
 upi_id text not null default 'YOUR-UPI-ID@bank',
 upi_name text not null default 'Ek Safar',
 ticket_price numeric not null default 150,
 admin_pin text not null default '123456'
);
insert into public.movie_settings(id) values(1) on conflict(id) do nothing;
create table if not exists public.movie_bookings (
 id uuid primary key default gen_random_uuid(),
 booking_code text unique not null default ('ES-' || upper(substr(replace(gen_random_uuid()::text,'-',''),1,8))),
 customer_name text not null,
 phone text not null,
 seats text[] not null,
 amount numeric not null,
 status text not null default 'pending' check(status in ('pending','approved','rejected')),
 utr text,
 created_at timestamptz not null default now()
);
-- RLS enabled. This starter policy is suitable for a controlled demo only.
alter table public.movie_settings enable row level security;
alter table public.movie_bookings enable row level security;
drop policy if exists "public read movie settings" on public.movie_settings;
create policy "public read movie settings" on public.movie_settings for select to anon, authenticated using (true);
drop policy if exists "public update movie settings demo" on public.movie_settings;
create policy "public update movie settings demo" on public.movie_settings for all to anon, authenticated using (true) with check (true);
drop policy if exists "public read bookings demo" on public.movie_bookings;
create policy "public read bookings demo" on public.movie_bookings for select to anon, authenticated using (true);
drop policy if exists "public create booking demo" on public.movie_bookings;
create policy "public create booking demo" on public.movie_bookings for insert to anon, authenticated with check (true);
drop policy if exists "public update bookings demo" on public.movie_bookings;
create policy "public update bookings demo" on public.movie_bookings for update to anon, authenticated using (true) with check (true);
-- NOTE: Before public launch, replace demo-wide policies with secure server-side admin auth,
-- prevent public access to customer records, and enforce seat locking transactionally.

-- Prevent overlapping active seats, even when two customers submit at nearly the same time.
create or replace function public.prevent_double_booking()
returns trigger language plpgsql as $$
begin
  perform pg_advisory_xact_lock(hashtext('ek-safar-seat-lock'));
  if new.status in ('pending','approved') and exists (
    select 1 from public.movie_bookings b
    where b.id <> coalesce(new.id, '00000000-0000-0000-0000-000000000000'::uuid)
      and b.status in ('pending','approved')
      and b.seats && new.seats
  ) then
    raise exception 'One or more selected seats are no longer available';
  end if;
  return new;
end;
$$;
drop trigger if exists movie_booking_no_overlap on public.movie_bookings;
create trigger movie_booking_no_overlap before insert or update of seats,status
on public.movie_bookings for each row execute function public.prevent_double_booking();
