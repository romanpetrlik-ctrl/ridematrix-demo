# RideMatrix — Initial state (2026-12-07)

This document summarises what is already implemented for RideMatrix and how the production VPS was set up. It is the starting point for the demo VPS. Sources: `RideMatrix-WEB` (README, Progress.md, howto.md) and `RideMatrix-VPS` (README, runtime files).

## 1. Repositories

| Repository | Purpose |
|---|---|
| `RideMatrix-WEB` | Express + EJS web application (staff, customer portal, public booking, fare checker) |
| `RideMatrix-API` | Backend API (auth/session, PostgreSQL access) |
| `RideMatrix-VPS` | Deployment script (`deploy-vps.sh`), Docker runtime files, operational notes |
| `ridematrix-demo` | This repository: demo VPS development |

## 2. Application state (WEB)

Implemented and merged to `main`:

- **Staff application:** bookings dashboard, new booking, booking detail, fare and airport/POI settings, customers, vehicles, drivers, dispatch calendar.
- **Public booking:** fare checker widget (one button: "Get indicative price", then "Book Now"); anonymous booking form; the booking is held until the guest confirms their email by magic link, reviews it with a fresh server price, and sends it. Creates the customer on send.
- **Customer account:** sign-in via magic link; dashboard; bookings lists (upcoming, past, archived); booking detail with PDF confirmation; receipt PDF for paid bookings; booking for signed-in customers at `/account/bookings/new` without email verification (manager read-only from CRM, passenger editable); "Back to your account" after booking.
- **Notifications:** booking e-mails through a delivery outbox with retry (booking received, changed, payment link, payment paid/cancelled, driver assignment, ICS to driver, review request); online booking alert to a staff address; SMS (Firetext) and WhatsApp settings.
- **Payments:** Stripe payment link for bookings, payment method settings (Invoice, Payment link, By card in vehicle), payment state shown as coloured bar.
- **Amendments:** fare amendment and service-time change for unpaid, unarchived bookings; payment method change.
- **Customer how-to:** `howto.md` in `RideMatrix-WEB`.

Database migrations run at application start, before the server listens (fail-fast). Latest migrations: `0074_online_request_alert_outbox`, `0075_public_booking_pending_submission`.

Open items in WEB: customer self-service profile changes beyond the passenger; end-to-end browser verification of the account booking flow with a real signed-in account; production SMTP verification of the online booking alert.

## 3. Production VPS (`RideMatrix-VPS`)

### Base setup
- OS: Ubuntu 24.04 LTS or newer.
- Base path: `/opt/ridematrix`. Expected source directories: `/opt/ridematrix/ridematrix-web`, `/opt/ridematrix/ridematrix-api`, runtime in `/opt/ridematrix/runtime`.
- Steps run from `deploy-vps.sh` one at a time: `step:fail2ban` (sshd jail, ports 22 and 2222), `step:docker` (Docker Engine and Compose plugin), `step:beszel` (monitoring hub and agent).
- Docker network `ridematrix_runtime`. Web listens on `5080`, API on `4000`. Web calls the API at `http://ridematrix-api:4000`; the API reaches PostgreSQL at `ridematrix-postgres:5432`. Inside containers, do not use `127.0.0.1`.
- Compose file in the repo defines `web` and `api` (both `restart: unless-stopped`). The repository does not define PostgreSQL, reverse proxy, Adminer or Mailpit; those are referenced in the README but not in the compose file.

### Production runtime (as documented)
- Web and API containers, Docker and runtime survive a VPS reboot (verified on the production VPS).
- Public domain: `app.ridematrix.uk` (web). Reverse proxy is Nginx Proxy Manager; certificates are issued by Let's Encrypt.
- Database backup: daily backup on the VPS. Hourly external backup is planned.
- E-mail: Amazon SES SMTP, verified.

### Open checklist items (production)
- Restore procedure verified (backup creation is in place; restore is not yet verified).
- API public hostname is not decided. The old `api.romanairporttransfers.co.uk` entries were removed (PR #34 in `RideMatrix-VPS`).
- Production environment values: confirm `APP_BASE_URL`, `API_BASE_URL`, `NODE_ENV=production`, and `TRUSTED_PROXY_IPS` (set to the reverse proxy address).
- Confirm the product-facing domain plan for `ridematrix.uk`.

## 4. Decisions

- Production web runs on `ridematrix.uk` (`app.ridematrix.uk`). The operator domain `romanairporttransfers.co.uk` remains the business website and mailbox domain; moving RideMatrix there is a possible later change, not a commitment.
- Demo runs on a separate VPS and is not part of production.
- Stack, deployment steps and runtime layout stay as described in `RideMatrix-VPS`.

## 5. Demo scope (to be defined)

- Which components the demo needs (database, reverse proxy, mail capture, admin UI). The project documentation will decide.
- Demo domain and TLS approach.
- Demo data policy: no production data; test bookings only.
