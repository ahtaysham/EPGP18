
-- IIMK EPGP-18 Cohort Community schema
-- Run this once in Supabase Dashboard > SQL Editor.
-- Public directory data is visible only to authenticated users.
-- Mobile numbers are stored separately and only the owner can read/update them.

create table if not exists public.cohort_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  roll_number text not null,
  section text,
  city text,
  centre text,
  bio text,
  updated_at timestamptz not null default now()
);

create unique index if not exists cohort_profiles_roll_number_unique
  on public.cohort_profiles (lower(roll_number));

create table if not exists public.private_contacts (
  user_id uuid primary key references auth.users(id) on delete cascade,
  mobile text,
  updated_at timestamptz not null default now()
);

create table if not exists public.course_enrollments (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  course_id text not null,
  track integer not null check (track between 1 and 5),
  course_code text not null,
  course_name text not null,
  created_at timestamptz not null default now(),
  unique (user_id, course_id)
);

create index if not exists course_enrollments_course_id_idx
  on public.course_enrollments (course_id);
create index if not exists course_enrollments_user_id_idx
  on public.course_enrollments (user_id);

alter table public.cohort_profiles enable row level security;
alter table public.private_contacts enable row level security;
alter table public.course_enrollments enable row level security;

grant select, insert, update on public.cohort_profiles to authenticated;
grant select, insert, update on public.private_contacts to authenticated;
grant select, insert, delete on public.course_enrollments to authenticated;

drop policy if exists "Signed-in cohort can view profiles" on public.cohort_profiles;
create policy "Signed-in cohort can view profiles"
on public.cohort_profiles for select to authenticated
using ((select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

drop policy if exists "Students create their own profile" on public.cohort_profiles;
create policy "Students create their own profile"
on public.cohort_profiles for insert to authenticated
with check ((select auth.uid()) = id and (select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

drop policy if exists "Students update their own profile" on public.cohort_profiles;
create policy "Students update their own profile"
on public.cohort_profiles for update to authenticated
using ((select auth.uid()) = id)
with check ((select auth.uid()) = id and (select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

drop policy if exists "Students view their own private contact" on public.private_contacts;
create policy "Students view their own private contact"
on public.private_contacts for select to authenticated
using ((select auth.uid()) = user_id and (select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

drop policy if exists "Students add their own private contact" on public.private_contacts;
create policy "Students add their own private contact"
on public.private_contacts for insert to authenticated
with check ((select auth.uid()) = user_id and (select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

drop policy if exists "Students update their own private contact" on public.private_contacts;
create policy "Students update their own private contact"
on public.private_contacts for update to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id and (select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

drop policy if exists "Cohort can view course enrolments" on public.course_enrollments;
create policy "Cohort can view course enrolments"
on public.course_enrollments for select to authenticated
using ((select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

drop policy if exists "Students add their own enrolments" on public.course_enrollments;
create policy "Students add their own enrolments"
on public.course_enrollments for insert to authenticated
with check ((select auth.uid()) = user_id and (select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

drop policy if exists "Students remove their own enrolments" on public.course_enrollments;
create policy "Students remove their own enrolments"
on public.course_enrollments for delete to authenticated
using ((select auth.uid()) = user_id and (select auth.jwt() ->> 'email') ilike '%@iimk.ac.in');

-- Enable live database change events for the shared directory.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'cohort_profiles'
  ) then
    alter publication supabase_realtime add table public.cohort_profiles;
  end if;

  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'course_enrollments'
  ) then
    alter publication supabase_realtime add table public.course_enrollments;
  end if;
end $$;
