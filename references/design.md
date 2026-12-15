# Design notes and prior art

| Idea | Taken from | How it shows up here |
|---|---|---|
| Hierarchical summary DAG with lossless pointers | **LCM — Lossless Context Management** (Ehrlich & Blackman, Voltropy, 2026; arXiv 2605.04050) | `_sources` (lossless) → `sessions` (D0) → hubs/timeline (D1) → `INDEX.md` (D2). Every leaf keeps `source_url` / source path. |
| Tree of summaries at several levels | **RAPTOR** (Sarthi et al., ICLR 2024) | Same tree, but grouped by project and by date rather than embedding clusters. That makes incremental updates cheap, avoiding RAPTOR's known rebuild cost. |
| Temporal knowledge graph, facts with validity | **Zep / Graphiti** (Rasmussen et al., 2025) | Every node is dated. Hubs keep dated `Current state` and append-only `Key decisions`. |
| Zettelkasten notes that evolve | **A-MEM** (Xu et al., NeurIPS 2025) | A new session can refresh an existing hub's state. Links are typed and bidirectional. |
| Small always-in-context core + searchable archive | **MemGPT / Letta** | `INDEX.md` is the "core memory". Everything else is read on demand. |
| Plain markdown entities, relations and Obsidian graph | **Basic Memory** (basicmachines-co) | Frontmatter relations plus `[[wikilinks]]`. Open the repo as an Obsidian vault to get the graph view. |

## Why not a real graph database?

- Markdown is readable by both a person and a model, diffable, and free to host in a private git repo.
- `graph/edges.csv` and `graph/graph.json` are generated, so you can load them into Neo4j, NetworkX or Gephi any time without making them the source of truth.

## Token budget (rough)

| Operation | Typical tokens |
|---|---|
| Read `INDEX.md` | 1–2k |
| Process one chat from its summary | ~1k in, ~400 out |
| Process one export / Claude Code session via digest | ~1.5k in, ~400 out |
| Daily run with 3–5 new chats | ~10–15k total |
| Answer "how did I fix X" | INDEX-free: grep `errors/INDEX.md` + one leaf, about 1k |

## Sources of truth and dedupe keys

| Source | Key | How it arrives |
|---|---|---|
| claude.ai chats (outside Projects) | chat UUID | past-chat tools in the scheduled run |
| claude.ai Project chats and Cowork | chat UUID | data export zip → `wg.py ingest-export` |
| Claude Code (local) | `cc-<sessionId>` | copy of `~/.claude/projects` → `wg.py ingest-claude-code` |
| Git | `git-<owner/repo>-<date>` | shallow clone → `wg.py git-activity` |

The same chat can come through both the chat tools and the export. It's processed once, because the key is the UUID.
