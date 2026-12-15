---
id: clinic-app
type: project
title: Clinic App
summary: Appointment + prescription app for a small clinic
status: active
area: professional
aliases: [clinic, rx app]
repos: []
part_of: []
depends_on: []
uses: [supabase, vercel]
related: [health-api]
client_of: []
last_touched: 2026-12-03
session_count: 2
---

# Clinic App

## Current state

- 2026-12-12: MVP live; next is login hardening.

## Key decisions

- 2026-12-01: Postgres over Firestore (row-level security).

<!-- auto:sessions -->
## Sessions (auto)

- 2026-12-03 · [Deploy clinic app to Vercel](../sessions/2026/12/2026-12-03-deploy-clinic-app-to-vercel.md) · claude-chat
- 2026-12-01 · [Pick database for clinic app](../sessions/2026/12/2026-12-01-pick-database-for-clinic-app.md) · claude-chat
<!-- /auto:sessions -->

<!-- auto:links -->
## Graph links (auto)

- related → [Health Records API](health-api.md)
- uses → [Supabase](../entities/supabase.md)
- uses → [Vercel](../entities/vercel.md)
<!-- /auto:links -->
