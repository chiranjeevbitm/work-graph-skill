---
id: health-api
type: project
title: Health Records API
summary: FHIR-style records gateway for partner hospitals
status: active
area: professional
aliases: [fhir, gateway]
repos: []
part_of: []
depends_on: [company-setup]
uses: [azure]
related: []
client_of: []
last_touched: 2026-12-09
session_count: 1
---

# Health Records API

## Current state

- 2026-12-12: MVP live; next is login hardening.

## Key decisions

- 2026-12-01: Postgres over Firestore (row-level security).

<!-- auto:sessions -->
## Sessions (auto)

- 2026-12-09 · [Records API auth design](../sessions/2026/12/2026-12-09-records-api-auth-design.md) · claude-chat
<!-- /auto:sessions -->

<!-- auto:links -->
## Graph links (auto)

- depends_on → [Company setup](company-setup.md)
- uses → [Azure](../entities/azure.md)
- related ← [Clinic App](clinic-app.md)
<!-- /auto:links -->
