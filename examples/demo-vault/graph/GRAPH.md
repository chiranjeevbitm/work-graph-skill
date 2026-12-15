# Project graph (auto)

Projects and what they connect to. Session-level links are in `edges.csv` / `graph.json`; open the repo in Obsidian for the full graph view.

```mermaid
graph LR
  clinic_app["Clinic App"] -->|related| health_api["Health Records API"]
  clinic_app["Clinic App"] -->|uses| supabase["Supabase"]
  clinic_app["Clinic App"] -->|uses| vercel["Vercel"]
  health_api["Health Records API"] -->|depends_on| company_setup["Company setup"]
  health_api["Health Records API"] -->|uses| azure["Azure"]
```
