-- Product Rewired Guest Operations
-- Run this in Supabase SQL Editor before importing the guest seed data.
create extension if not exists pgcrypto;

create table if not exists public.guests (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  is_walk_in boolean not null default false,
  spoc text,
  is_panelist boolean not null default false,
  is_debate_guest boolean not null default false,
  debate_team text,
  email text, phone text, company text, designation text, location text, linkedin text,
  participation_preference text, product_debate_expertise text, transport_required text,
  residential_address text, pin_code text, additional_member_names text, confirmation text,
  call_log text, spoc_remarks text, registration_timestamp text, travel jsonb,
  gate_entry_at timestamptz, registration_at timestamptz, campus_welcome_at timestamptz,
  venue_arrival_at timestamptz, spoc_handover_at timestamptz,
  assistance_requested boolean not null default false,
  assistance_owner text, current_location text, updated_at timestamptz default now()
);

create table if not exists public.guest_events (
  id uuid primary key default gen_random_uuid(),
  guest_id uuid not null references public.guests(id) on delete cascade,
  stage text not null,
  action text not null,
  note text,
  actor_email text not null,
  created_at timestamptz not null default now()
);
create index if not exists guest_events_guest_id_created_at_idx on public.guest_events(guest_id, created_at desc);
create index if not exists guests_spoc_idx on public.guests(spoc);

alter table public.guests enable row level security;
alter table public.guest_events enable row level security;
-- All signed-in club members can view and coordinate guests.
create policy "signed-in members can view guests" on public.guests for select to authenticated using (true);
create policy "signed-in members can update guests" on public.guests for update to authenticated using (true) with check (true);
create policy "signed-in members can add guests" on public.guests for insert to authenticated with check (true);
create policy "signed-in members can view guest activity" on public.guest_events for select to authenticated using (true);
create policy "signed-in members can add guest activity" on public.guest_events for insert to authenticated with check (true);
grant select, insert, update on public.guests to authenticated;
grant select, insert on public.guest_events to authenticated;
