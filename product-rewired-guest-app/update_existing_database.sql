-- Run once on an existing Product Rewired Supabase database.
ALTER TABLE public.guests
  ADD COLUMN IF NOT EXISTS is_debate_guest boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS debate_team text;

-- Remove cancelled registrations and registrations beyond Balaji Kalyansundaram.
DELETE FROM public.guests
WHERE lower(trim(name)) IN (
  'kushagra mohan',
  'krishnan gopalrao',
  'santhosh',
  'raja suriyakumar'
);

-- Then run seed_guests.sql. Retained records reuse their original UUIDs,
-- so existing journey timestamps and guest_events remain attached.
