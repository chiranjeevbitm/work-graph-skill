# Errors & fixes (auto)

2 entries, newest first. Format: symptom → cause → fix.

| Date | Project | Error → fix | Session |
|---|---|---|---|
| 2026-12-09 | [Health Records API](../projects/health-api.md) | 401 on every call → clock skew on JWT `iat` → added 60s leeway | [Records API auth design](../sessions/2026/12/2026-12-09-records-api-auth-design.md) |
| 2026-12-03 | [Clinic App](../projects/clinic-app.md) | Build failed `vite: not found` → vite was a devDependency and prod install skipped it → moved vite to dependencies | [Deploy clinic app to Vercel](../sessions/2026/12/2026-12-03-deploy-clinic-app-to-vercel.md) |
