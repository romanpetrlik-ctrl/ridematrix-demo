# ridematrix-demo

Development of a demo VPS for RideMatrix software: a public, resettable sandbox that lets prospective customers try the product before buying a licence.

## Purpose

- Show RideMatrix (staff app, customer portal, public booking) with seeded test data.
- Offer a 90-day trial path that ends in an annual licence and a self-installed production VPS.
- Reset the whole demo every 24 hours so nothing persists between visitors.

## Scope

| Component | Source repository | Demo notes |
|---|---|---|
| Web (Express + EJS) | `RideMatrix-WEB` | Demo banner, link to mailbox |
| API (Fastify) | `RideMatrix-API` | Magic-link auth, licence check (planned) |
| PostgreSQL | – | Recreated on every reset |
| Mailpit | – | Captures all outgoing mail; no persistent storage |
| Reverse proxy | Nginx Proxy Manager | Let's Encrypt TLS, basic auth on mailbox |

Deployment scripts and runtime layout are based on `RideMatrix-VPS`.

## Data policy

- No production or customer data.
- Demo data is test data only, marked `source = 'demo'`.
- Mail is never delivered outside the VPS.

## Reset

A full reinstall runs every 24 hours at 03:00 UTC (systemd timer `runtime/systemd/ridematrix-demo-reset.timer`). `runtime/scripts/reset-demo.sh` stops the stack, removes volumes (database, mail), starts it again, and reseeds. It refuses to run unless `runtime/.env` sets `DEPLOYMENT_MODE=demo` and the API database points to `ridematrix-postgres`.

## Documentation

- `Initial.md`: current state of RideMatrix and the production VPS.
- `Progress.md`: step-by-step project status.

## Status

See `Progress.md`.
