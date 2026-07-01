-- ============================================================
-- CloudHealth  –  Step 4-7 schema additions
-- Run this in: Supabase Dashboard → SQL Editor → New query
-- Run AFTER schema.sql
-- ============================================================

-- Step 4: Contact messages ────────────────────────────────────

create table if not exists contact_messages (
  id         uuid        primary key default gen_random_uuid(),
  name       text        not null,
  email      text        not null,
  message    text        not null,
  created_at timestamptz not null default now()
);

alter table contact_messages enable row level security;

drop policy if exists "anon_insert_contact" on contact_messages;
drop policy if exists "auth_read_contact"   on contact_messages;

create policy "anon_insert_contact" on contact_messages
  for insert with check (true);

create policy "auth_read_contact" on contact_messages
  for select using (auth.uid() is not null);

-- Step 5: Notifications ───────────────────────────────────────

create table if not exists notifications (
  id         uuid        primary key default gen_random_uuid(),
  user_id    uuid        references auth.users (id) on delete cascade,
  title      text        not null,
  body       text        not null,
  read       boolean     not null default false,
  created_at timestamptz not null default now()
);

alter table notifications enable row level security;

drop policy if exists "user_read_notifications"   on notifications;
drop policy if exists "user_update_notifications" on notifications;

create policy "user_read_notifications" on notifications
  for select using (auth.uid() = user_id);

create policy "user_update_notifications" on notifications
  for update using (auth.uid() = user_id);

-- Seed 3 sample notifications for any user who signs in
-- (Replace 'YOUR-USER-UUID' with your actual auth.users id after signing in,
--  or insert dynamically via the app after login)
-- Example:
-- insert into notifications (user_id, title, body) values
--   ('<your-uuid>', 'Welcome to CloudHealth', 'Your infrastructure dashboard is ready.'),
--   ('<your-uuid>', 'High CPU Alert', 'prod-db-01 exceeded 80% CPU for 5 minutes.'),
--   ('<your-uuid>', 'New server added', 'worker-node-03 joined the us-west-2 region.');

-- Step 6: Server write policies ───────────────────────────────
-- (servers table already exists from schema.sql)

drop policy if exists "auth_insert_servers" on servers;
drop policy if exists "auth_update_servers" on servers;
drop policy if exists "auth_delete_servers" on servers;

create policy "auth_insert_servers" on servers
  for insert with check (auth.uid() is not null);

create policy "auth_update_servers" on servers
  for update using (auth.uid() is not null);

create policy "auth_delete_servers" on servers
  for delete using (auth.uid() is not null);

-- Step 7: Alert status column + write policy ──────────────────

alter table alerts
  add column if not exists status text not null default 'open'
  check (status in ('open', 'acknowledged', 'resolved'));

drop policy if exists "auth_update_alerts" on alerts;

create policy "auth_update_alerts" on alerts
  for update using (auth.uid() is not null);
