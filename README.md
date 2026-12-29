# AITMAAD TAISER TOWN

Separate Taiser Town plot-sale management app. Phase 1, Phase 2, and a shared Brokers directory.

## Setup required before using records
1. Create a NEW Supabase project dedicated to AITMAAD TAISER TOWN. Do not use the existing AITMAAD PMS Supabase project.
2. In the new project's SQL Editor, run `supabase-schema.sql`. Tables use Row Level Security; each signed-in user can access only their own records.
3. In Supabase Project Settings → API, copy the Project URL and anon/public key. Put them in `config.js`. Never use the `service_role` key in browser code.
4. Deploy this folder to the separate `Aitmaad-taiser-town` GitHub repository and Vercel project.
5. Open the site and create your account using the sign-in screen. If email confirmation is enabled, confirm the email before signing in.

## Fields implemented
- Properties (both phases): Sector, Square Yard, Plot Number, Paid Amount, Allotment Yes/No, multi-select Locations (Park Facing, Mosque Facing, Ground Facing, Nala Facing, 40/60/100/150 Feet Road, Corner, West Open, Commercial Facing, Single Belt).
- Source Owner: Owner Name and optional Owner Number.
- Source Estate: Office/Estate Name, Broker Name and optional Broker Number.
- Shared Brokers: Broker Name, Office Name, and three optional phone numbers.
- Property and broker records support search, edit, and delete.

## Notes
- This is a static frontend using Supabase JS v2 from jsDelivr.
- `config.js` contains placeholders until the separate Supabase project is created.
- No existing AITMAAD PMS files, database, or Vercel project should be changed.
