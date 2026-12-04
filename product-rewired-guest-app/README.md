# Product Rewired — Guest Operations

A mobile-friendly, shared guest coordination app for the Product Rewired event. It includes the consolidated guest directory, SPOC ownership, live campus-stage tracking, assistance requests/takeovers, and a timestamped activity trail.

## Stack
- React + TypeScript + Vite
- Supabase Auth, Postgres, Row Level Security, and Realtime
- Vercel hosting

## Included guest data
`seed_guests.sql` contains the 38 guest/panelist records consolidated from the supplied `Guests by SPOC` sheet and `Guest Travel Logistics` sheet. Blank source fields remain blank. Srivatsan Sundaravardan's travel details are included.

## 1. Create the Supabase project
1. Create a project at https://supabase.com.
2. Open **SQL Editor**.
3. Run `schema.sql` first.
4. Run `seed_guests.sql` second.
5. In **Authentication → Providers → Email**, enable email OTP/magic links.
6. For a club-only workspace, disable public sign-ups and invite the club members' email addresses from **Authentication → Users**. Only invited/authenticated users can read or update guest data under the included RLS policies.
7. In **Project Settings → API**, copy the Project URL and anon/public key.

## 2. Run locally
```bash
npm install
cp .env.example .env
```
Fill `.env`:
```env
VITE_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
VITE_SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
```
Then:
```bash
npm run dev
```

## 3. Deploy to Vercel
1. Push this folder to a GitHub repository.
2. In Vercel, import the repository.
3. Add `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` under **Project → Settings → Environment Variables** for Production (and Preview if needed).
4. Deploy. Vercel detects Vite automatically; build command is `npm run build`, output directory is `dist`.

## 4. Event-day workflow
- Search by guest name, company, phone, email, or SPOC.
- Add an unlisted walk-in guest from the event-day dashboard. Name is required; contact, organisation, designation and SPOC are optional. The new guest is immediately added to the shared directory and marked as having entered the gate.
- Expand a guest to view their contact and event information.
- Mark each journey stage complete. The app records the timestamp and signed-in volunteer.
- If a SPOC is busy, select **Request assistance**. It appears in the shared assistance queue. Another signed-in volunteer can select **I'll assist** to take ownership.
- Activity history shows who updated the guest and when.

## Journey stages
1. Gate entry
2. Registration
3. Campus welcome
4. Venue arrival
5. SPOC handover

The app intentionally does not expose guest records to anonymous visitors. Anyone who needs to use it must be signed in as an invited club member.

## Notes
- This is a starter production deployment: create the Supabase project, run the SQL scripts, invite club members, and add the Vercel environment variables before event use.
- The original registration workbook is not modified. Guest data is seeded into Supabase once; live event progress is stored in Supabase, not in the browser.


## Updated guest directory (4 Dec 2026)

The seed now contains 38 records:
- 28 regular registered guests (Kushagra Mohan and Krishnan Gopalrao removed as cancelled; registrations after Balaji Kalyansundaram excluded).
- 6 panelists, shown separately from regular guests.
- 4 debate guests, shown separately and tagged by Team 1 / Team 2.

The two students shown as the debate-team SPOCs are not added as guests:
- Team 1: SRESHTA B — SPOC for Bernice Jacinth and Sahil Riaz.
- Team 2: ANISH J — SPOC for Shankari Sadhasivam and Naina Taneja.

Debate guest contact details are transcribed from the supplied tentative list. Blank source fields remain blank. Bernice's email was read as `bjacinth@gmail.com`; please verify this spelling against the source if email delivery is important.

For a fresh database, run the updated `schema.sql` and `seed_guests.sql`.
For a database created using the earlier version, run `update_existing_database.sql`, then run the updated `seed_guests.sql`. The seed reuses the previous directory's UUIDs for retained guests and upserts those rows, preserving their journey timestamps and activity history.


## Walk-in guest support (existing database)
If you are using the already-created Supabase database, run `add_walkin_guest_support.sql` once in the Supabase SQL Editor before deploying this version. It adds the walk-in marker and grants signed-in club members permission to insert guest records. No existing guest records are changed.
