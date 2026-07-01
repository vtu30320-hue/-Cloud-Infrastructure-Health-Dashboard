-- ============================================================
-- CloudHealth  –  Supabase schema + seed data
-- Run this once in: Supabase Dashboard → SQL Editor → New query
-- ============================================================

-- 1. Tables ──────────────────────────────────────────────────

create table if not exists servers (
  id          uuid        primary key default gen_random_uuid(),
  name        text        not null,
  region      text        not null default 'us-east-1',
  status      text        not null check (status in ('healthy', 'warning', 'critical')),
  created_at  timestamptz not null default now()
);

create table if not exists alerts (
  id          uuid        primary key default gen_random_uuid(),
  title       text        not null,
  server_name text        not null,
  severity    text        not null check (severity in ('warning', 'critical')),
  created_at  timestamptz not null default now()
);

create table if not exists metrics (
  id          uuid        primary key default gen_random_uuid(),
  metric_type text        not null check (metric_type in ('cpu', 'memory', 'disk', 'network', 'uptime')),
  value       numeric     not null,
  recorded_at timestamptz not null default now()
);

-- 2. Row-Level Security ───────────────────────────────────────
-- Allow the anon key to read all rows (read-only public dashboard)

alter table servers enable row level security;
alter table alerts  enable row level security;
alter table metrics enable row level security;

drop policy if exists "anon_read_servers" on servers;
drop policy if exists "anon_read_alerts"  on alerts;
drop policy if exists "anon_read_metrics" on metrics;

create policy "anon_read_servers" on servers for select using (true);
create policy "anon_read_alerts"  on alerts  for select using (true);
create policy "anon_read_metrics" on metrics for select using (true);

-- 3. Seed data ────────────────────────────────────────────────

-- Servers (18 total → matches original dashboard)
insert into servers (name, region, status) values
  ('prod-web-01',      'us-east-1', 'healthy'),
  ('prod-web-02',      'us-east-1', 'healthy'),
  ('prod-web-03',      'us-west-2', 'healthy'),
  ('prod-db-01',       'us-east-1', 'warning'),
  ('prod-db-02',       'us-west-2', 'critical'),
  ('api-gateway',      'us-east-1', 'warning'),
  ('edge-router-west', 'us-west-2', 'warning'),
  ('edge-router-east', 'us-east-1', 'healthy'),
  ('storage-node-04',  'eu-west-1', 'critical'),
  ('storage-node-05',  'eu-west-1', 'critical'),
  ('cache-cluster-01', 'us-east-1', 'healthy'),
  ('worker-node-01',   'us-east-1', 'warning'),
  ('worker-node-02',   'us-east-1', 'critical'),
  ('worker-node-03',   'us-west-2', 'warning'),
  ('monitor-agent-01', 'us-east-1', 'healthy'),
  ('load-balancer-01', 'us-east-1', 'critical'),
  ('load-balancer-02', 'eu-west-1', 'critical'),
  ('vpn-gateway-01',   'us-east-1', 'warning')
on conflict do nothing;

-- Alerts
insert into alerts (title, server_name, severity, created_at) values
  ('High CPU Usage',           'prod-db-01',       'warning',  now() - interval '2 minutes'),
  ('Network Spikes Detected',  'edge-router-west',  'warning',  now() - interval '15 minutes'),
  ('Disk Space Critical',      'storage-node-04',   'critical', now() - interval '1 hour'),
  ('API Latency Degradation',  'api-gateway',       'warning',  now() - interval '2 hours')
on conflict do nothing;

-- Metrics – 20 time-series points per type, spaced 1 minute apart
-- CPU  (~35–75 %)
insert into metrics (metric_type, value, recorded_at) values
  ('cpu', 52, now() - interval '20 minutes'),
  ('cpu', 67, now() - interval '19 minutes'),
  ('cpu', 71, now() - interval '18 minutes'),
  ('cpu', 58, now() - interval '17 minutes'),
  ('cpu', 43, now() - interval '16 minutes'),
  ('cpu', 38, now() - interval '15 minutes'),
  ('cpu', 45, now() - interval '14 minutes'),
  ('cpu', 62, now() - interval '13 minutes'),
  ('cpu', 74, now() - interval '12 minutes'),
  ('cpu', 69, now() - interval '11 minutes'),
  ('cpu', 55, now() - interval '10 minutes'),
  ('cpu', 41, now() - interval '9 minutes'),
  ('cpu', 36, now() - interval '8 minutes'),
  ('cpu', 48, now() - interval '7 minutes'),
  ('cpu', 63, now() - interval '6 minutes'),
  ('cpu', 70, now() - interval '5 minutes'),
  ('cpu', 66, now() - interval '4 minutes'),
  ('cpu', 51, now() - interval '3 minutes'),
  ('cpu', 44, now() - interval '2 minutes'),
  ('cpu', 39, now() - interval '1 minute');

-- Memory (~55–80 %)
insert into metrics (metric_type, value, recorded_at) values
  ('memory', 62, now() - interval '20 minutes'),
  ('memory', 65, now() - interval '19 minutes'),
  ('memory', 68, now() - interval '18 minutes'),
  ('memory', 70, now() - interval '17 minutes'),
  ('memory', 67, now() - interval '16 minutes'),
  ('memory', 63, now() - interval '15 minutes'),
  ('memory', 60, now() - interval '14 minutes'),
  ('memory', 58, now() - interval '13 minutes'),
  ('memory', 61, now() - interval '12 minutes'),
  ('memory', 66, now() - interval '11 minutes'),
  ('memory', 72, now() - interval '10 minutes'),
  ('memory', 75, now() - interval '9 minutes'),
  ('memory', 78, now() - interval '8 minutes'),
  ('memory', 74, now() - interval '7 minutes'),
  ('memory', 70, now() - interval '6 minutes'),
  ('memory', 68, now() - interval '5 minutes'),
  ('memory', 65, now() - interval '4 minutes'),
  ('memory', 63, now() - interval '3 minutes'),
  ('memory', 67, now() - interval '2 minutes'),
  ('memory', 71, now() - interval '1 minute');

-- Disk (~40–80 %)
insert into metrics (metric_type, value, recorded_at) values
  ('disk', 58, now() - interval '20 minutes'),
  ('disk', 75, now() - interval '19 minutes'),
  ('disk', 42, now() - interval '18 minutes'),
  ('disk', 68, now() - interval '17 minutes'),
  ('disk', 71, now() - interval '16 minutes'),
  ('disk', 55, now() - interval '15 minutes'),
  ('disk', 63, now() - interval '14 minutes'),
  ('disk', 78, now() - interval '13 minutes'),
  ('disk', 47, now() - interval '12 minutes'),
  ('disk', 65, now() - interval '11 minutes'),
  ('disk', 72, now() - interval '10 minutes'),
  ('disk', 60, now() - interval '9 minutes'),
  ('disk', 43, now() - interval '8 minutes'),
  ('disk', 69, now() - interval '7 minutes'),
  ('disk', 74, now() - interval '6 minutes'),
  ('disk', 58, now() - interval '5 minutes'),
  ('disk', 67, now() - interval '4 minutes'),
  ('disk', 44, now() - interval '3 minutes'),
  ('disk', 70, now() - interval '2 minutes'),
  ('disk', 48, now() - interval '1 minute');

-- Network (~150–800 Mbps)
insert into metrics (metric_type, value, recorded_at) values
  ('network', 420, now() - interval '20 minutes'),
  ('network', 680, now() - interval '19 minutes'),
  ('network', 750, now() - interval '18 minutes'),
  ('network', 510, now() - interval '17 minutes'),
  ('network', 340, now() - interval '16 minutes'),
  ('network', 290, now() - interval '15 minutes'),
  ('network', 480, now() - interval '14 minutes'),
  ('network', 620, now() - interval '13 minutes'),
  ('network', 580, now() - interval '12 minutes'),
  ('network', 390, now() - interval '11 minutes'),
  ('network', 710, now() - interval '10 minutes'),
  ('network', 460, now() - interval '9 minutes'),
  ('network', 230, now() - interval '8 minutes'),
  ('network', 550, now() - interval '7 minutes'),
  ('network', 640, now() - interval '6 minutes'),
  ('network', 380, now() - interval '5 minutes'),
  ('network', 495, now() - interval '4 minutes'),
  ('network', 720, now() - interval '3 minutes'),
  ('network', 310, now() - interval '2 minutes'),
  ('network', 270, now() - interval '1 minute');

-- Uptime (~98.5–100 %)
insert into metrics (metric_type, value, recorded_at) values
  ('uptime', 99.9, now() - interval '20 minutes'),
  ('uptime', 99.8, now() - interval '19 minutes'),
  ('uptime', 99.9, now() - interval '18 minutes'),
  ('uptime', 100,  now() - interval '17 minutes'),
  ('uptime', 99.7, now() - interval '16 minutes'),
  ('uptime', 99.5, now() - interval '15 minutes'),
  ('uptime', 98.8, now() - interval '14 minutes'),
  ('uptime', 99.1, now() - interval '13 minutes'),
  ('uptime', 99.6, now() - interval '12 minutes'),
  ('uptime', 99.9, now() - interval '11 minutes'),
  ('uptime', 100,  now() - interval '10 minutes'),
  ('uptime', 99.8, now() - interval '9 minutes'),
  ('uptime', 99.4, now() - interval '8 minutes'),
  ('uptime', 99.7, now() - interval '7 minutes'),
  ('uptime', 99.9, now() - interval '6 minutes'),
  ('uptime', 100,  now() - interval '5 minutes'),
  ('uptime', 99.8, now() - interval '4 minutes'),
  ('uptime', 99.6, now() - interval '3 minutes'),
  ('uptime', 99.9, now() - interval '2 minutes'),
  ('uptime', 100,  now() - interval '1 minute');
