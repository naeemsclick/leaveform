-- Run this entire script in Supabase Dashboard -> SQL Editor -> New query -> Run

create table if not exists public.leave_submissions (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  year int not null default extract(year from now())::int,
  action_type text not null,
  app_no text,
  form_date text,
  employee_name text,
  employee_id text,
  designation text,
  department text,
  phone text,
  application_date text,
  leave_types text,
  start_date text,
  end_date text,
  total_days text,
  reason text,
  backup_name text,
  handover_date text,
  handover_to text,
  backup_consent text
);

create index if not exists idx_leave_submissions_year on public.leave_submissions (year desc, created_at desc);

alter table public.leave_submissions enable row level security;

drop policy if exists "Allow public insert" on public.leave_submissions;
create policy "Allow public insert"
  on public.leave_submissions
  for insert
  to anon, authenticated
  with check (true);

drop policy if exists "Allow authenticated select" on public.leave_submissions;
create policy "Allow authenticated select"
  on public.leave_submissions
  for select
  to authenticated
  using (true);

drop policy if exists "Allow authenticated delete" on public.leave_submissions;
create policy "Allow authenticated delete"
  on public.leave_submissions
  for delete
  to authenticated
  using (true);
