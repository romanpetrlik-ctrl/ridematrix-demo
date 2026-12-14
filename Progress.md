# Progress

Status of the RideMatrix demo VPS project. Update this file with each merged step.

Legend: `[x]` done, `[~]` in progress, `[ ]` not started.

## Phase 0 – Definition

- [x] Repository inventory (WEB, API, VPS, demo) and initial state documented in `Initial.md`
- [x] Project README and this progress file created
- [ ] Confirm demo scope: components, domain, TLS approach, data policy
- [ ] Confirm trial and licence policy (90-day demo, annual licence, offline vs. online check)

## Phase 1 – Demo VPS infrastructure

- [ ] Choose demo domain and reverse proxy (Nginx Proxy Manager, Let's Encrypt)
- [ ] Demo compose stack: PostgreSQL, API, web, Mailpit
- [ ] Mailpit service on internal network `ridematrix_runtime`; SMTP only internal; web UI behind reverse proxy with basic auth
- [ ] "Mailbox" link in the demo banner in the web app
- [ ] Non-persistent Mailpit storage (cleared on reinstall)

## Phase 2 – Demo lifecycle

- [ ] Full reinstall script (stop, drop volumes, recreate DB, start) for `DEPLOYMENT_MODE=demo`
- [ ] Safety guard: refuse reset when `NODE_ENV=production` or `DEPLOYMENT_MODE` is not `demo`
- [ ] systemd timer for daily reset at 03:00 UTC
- [ ] Demo seed data only, `source = 'demo'`, no production data

## Phase 3 – Trial and licence (out of demo scope, design only)

- [ ] Tenant licence model (`DEMO`, `DEMO_EXPIRED`, `LICENSED`, `GRACE`, `SUSPENDED`)
- [ ] Signed licence key (Ed25519) and startup verification
- [ ] Annual purchase flow

## Phase 4 – Self-install production VPS

- [ ] `deploy-vps.sh` accepts licence key
- [ ] Documented self-install guide

## Log

- 2026-12-14: Project initialised; README and Progress created.
