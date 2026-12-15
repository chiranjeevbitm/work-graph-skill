# Schema

Node id = filename stem. It must be unique across the vault, because Obsidian resolves `[[links]]` by stem.
Use lowercase kebab-case. Sessions are prefixed with their date: `2026-12-12-api-auth-design`.

## Node types

| type | folder | who writes it | notes |
|---|---|---|---|
| session | `sessions/YYYY/MM/` | model, once | one per chat / Claude Code session / git day |
| project | `projects/` | model writes `summary`, `Current state` and `Key decisions`; rest is auto | hub |
| entity | `entities/` | auto stub; model may add a line | tools, services, platforms, repos, orgs |
| person | `people/` | auto stub; model may add relationship | only what the user stated |
| timeline | `timeline/YYYY/` | auto, plus model narrative | one per month |

## Session frontmatter

```yaml
---
id: 2026-12-12-api-auth-design
type: session
title: API auth design
date: 2026-12-12            # day the work happened (chat created_at)
updated: 2026-12-12T12:03:29Z
source: claude-chat         # claude-chat | claude-project | cowork | claude-code | git
source_url: https://claude.ai/chat/<uuid>
source_key: <uuid>          # dedupe key used by seen/mark
area: professional          # professional | personal
projects: [health-api]
entities: [azure, chrome]
people: []
tags: [auth]
status: done                # done | open
---
```

Body sections, in this order: `## Summary`, `## What was done`, `## Errors & fixes`, `## Decisions & next steps`.
`rebuild` appends an auto `## Links` block with GitHub-clickable links.

Error bullets are parsed into `errors/INDEX.md`. Write them as one line:
`- <symptom> → <cause> → <fix>` (for example `- Vercel build failed: "vite: not found" → devDependency missing in prod install → moved vite to dependencies`).

## Project hub

```yaml
---
id: clinic-app
type: project
title: Clinic App
summary: Appointment + prescription app for a small clinic (React/Vite + FastAPI + Supabase)
status: active              # active | paused | done | idea | stub
area: professional
started: 2026-11-01
aliases: [clinic, rx app, clinic-web]
repos: [you/clinic-app, you/clinic-api]
urls: []
part_of: [my-startup]
depends_on: []
uses: [supabase, azure, vercel]
related: [health-api]
client_of: []
---
# Clinic App

## Current state
_(≤10 lines, dated, model-maintained)_

## Key decisions
_(append-only, dated)_
```

`rebuild` maintains `last_touched`, `session_count` and the auto `## Sessions` / `## Graph links` blocks.

## Relation vocabulary

| key | meaning | example |
|---|---|---|
| projects (on a session) | session is **about** the project | session → about → hub |
| entities | **uses** a tool/service | session → uses → vercel |
| people | **with** a person | session → with → brother |
| part_of | hub is a sub-project of | clinic-app → part_of → my-startup |
| depends_on | blocked by / needs | health-api → depends_on → company-setup |
| uses | hub-level stack | clinic-app → uses → supabase |
| related | loose association | clinic-app → related → health-api |
| client_of / serves | business relationship | hospital-portal → client_of → my-startup |
| supersedes | newer version replaces older | clinic-app → supersedes → clinic-v1 |
| mentions | `[[wikilink]]` in body (auto) | |

## Choosing hubs

- Reuse an existing hub whenever the title, aliases or repos match. Add new aliases rather than creating near-duplicates.
- A one-off question (for example "explain X") gets a leaf with `projects: [misc-<area>]` such as `misc-professional` or `misc-personal`, so the graph stays connected without clutter.
- Split a hub only when two clearly separate products emerge. Link them with `related` or `part_of`.
