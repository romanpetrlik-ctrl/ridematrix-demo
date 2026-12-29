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
- [x] Demo compose stack: PostgreSQL, API, web, Mailpit (`runtime/docker-compose.yml`, PR #3)
- [x] Mailpit service on internal network `ridematrix_runtime`; SMTP not published; UI port 8025 internal only (basic auth at reverse proxy still to do)
- [ ] Runtime verified end-to-end on a Docker host (compose plugin missing in dev sandbox; only YAML parsed so far)
- [ ] Reverse proxy: `demo.ridematrix.uk` on NPM, Mailpit UI on its own subdomain with basic auth
- [ ] Web/API env wiring verified against migrations (DB schema on a clean Postgres)
- [ ] "Mailbox" link in the demo banner in the web app
- [ ] Non-persistent Mailpit storage (cleared on reinstall)

## Phase 2 – Demo lifecycle

- [x] Reset script `runtime/scripts/reset-demo.sh` with guard (`DEPLOYMENT_MODE=demo`, DB host check); blind-tested with stub docker and shellcheck (PR #5)
- [x] systemd service and timer (`runtime/systemd/`, 03:00 UTC)
- [ ] Timer verified on a real VPS (`systemctl list-timers`, manual `systemctl start`)
- [ ] Demo seed data only, `source = 'demo'`, no production data

## Phase 3 – Trial and licence (out of demo scope, design only)

- [ ] Tenant licence model (`DEMO`, `DEMO_EXPIRED`, `LICENSED`, `GRACE`, `SUSPENDED`)
- [ ] Signed licence key (Ed25519) and startup verification
- [ ] Annual purchase flow

## Phase 4 – Self-install production VPS

- [ ] `deploy-vps.sh` accepts licence key
- [ ] Documented self-install guide

## Log

- 2026-12-14: Project initialised; README and Progress created (PR #2).
- 2026-12-14: Decided demo-specific deployment files live in this repo; `RideMatrix-VPS` is read-only reference for `step:fail2ban` and `step:docker`.
- 2026-12-14: Demo domain `demo.ridematrix.uk`. VPS not yet purchased.
- 2026-12-14: Demo compose stack and env examples added (PR #3).
