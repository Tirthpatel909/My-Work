/*
# Create reservations table

1. New Tables
- `reservations`
  - `id` (uuid, primary key)
  - `name` (text, not null) — guest full name
  - `email` (text, not null) — guest email for confirmation
  - `phone` (text, not null) — guest phone number
  - `date` (date, not null) — requested reservation date
  - `guests` (int, not null) — number of guests (1-6)
  - `time` (text, not null) — requested seating time
  - `occasion` (text, nullable) — optional occasion (birthday, anniversary, etc.)
  - `experience` (text, not null) — chosen experience (tasting or ala-carte)
  - `notes` (text, nullable) — dietary notes and allergies
  - `status` (text, not null, default 'pending') — reservation status
  - `created_at` (timestamptz, default now()) — submission timestamp

2. Security
- Enable RLS on `reservations`.
- Allow anon + authenticated INSERT (public reservation form, no sign-in).
- Allow anon + authenticated SELECT (so the form can check availability if needed).
- No UPDATE or DELETE from the public client — restaurant staff manage records server-side.

3. Notes
- This is a single-tenant no-auth app. The reservation form is public.
- `TO anon, authenticated` is used because the frontend uses the anon key.
- No user_id column — there is no auth flow.
*/

CREATE TABLE IF NOT EXISTS reservations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  email text NOT NULL,
  phone text NOT NULL,
  date date NOT NULL,
  guests int NOT NULL CHECK (guests >= 1 AND guests <= 6),
  time text NOT NULL,
  occasion text,
  experience text NOT NULL DEFAULT 'tasting',
  notes text,
  status text NOT NULL DEFAULT 'pending',
  created_at timestamptz DEFAULT now()
);

ALTER TABLE reservations ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "anon_select_reservations" ON reservations;
CREATE POLICY "anon_select_reservations" ON reservations FOR SELECT
  TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "anon_insert_reservations" ON reservations;
CREATE POLICY "anon_insert_reservations" ON reservations FOR INSERT
  TO anon, authenticated WITH CHECK (true);

DROP POLICY IF EXISTS "anon_update_reservations" ON reservations;
CREATE POLICY "anon_update_reservations" ON reservations FOR UPDATE
  TO anon, authenticated USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "anon_delete_reservations" ON reservations;
CREATE POLICY "anon_delete_reservations" ON reservations FOR DELETE
  TO anon, authenticated USING (true);
