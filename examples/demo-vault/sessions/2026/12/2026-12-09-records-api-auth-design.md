---
id: 2026-12-09-records-api-auth-design
type: session
title: Records API auth design
date: 2026-12-09
updated: 2026-12-09
source: claude-chat
source_url: "https://claude.ai/chat/00000000-demo"
source_key: demo-2026-12-09
area: professional
projects: [health-api]
entities: [azure]
people: []
tags: []
status: done
---

# Records API auth design

## Summary

Designed token flow and consent screens.

## What was done

- Designed token flow and consent screens.

## Errors & fixes

- 401 on every call → clock skew on JWT `iat` → added 60s leeway

## Decisions & next steps

-

<!-- auto:links -->
## Links (auto)

- about → [Health Records API](../../../projects/health-api.md)
- uses → [Azure](../../../entities/azure.md)
- source → [original conversation](https://claude.ai/chat/00000000-demo)
<!-- /auto:links -->
