# Implementation Plan (Node Backend)

## Phase 1: Core API (1-2 semaines)
- Auth: register/login/refresh/logout
- Users: profile + role mapping
- Listings: create/list/details + moderation status
- Storage: upload images vers S3/R2
- Prisma migrations + seed data

Exit criteria:
- App Flutter lit et cree des annonces via API
- 0 endpoint critique sans validation schema

## Phase 2: Realtime + Admin (1-2 semaines)
- Chat websocket (rooms + presence + typing)
- Notifications in-app + push queue
- Admin APIs: pending listings, verification review, user moderation
- Audit log sur actions admin

Exit criteria:
- Flux seller/admin complet de moderation
- Chat mobile stable en multi-onglets

## Phase 3: Hardening for scale (1-2 semaines)
- Redis cache + invalidation
- BullMQ workers pour taches async
- Rate limiting avance + anti-spam chat
- Observabilite (metrics, traces, dashboards)
- Load test progressif 1k -> 3k -> 10k connexions

Exit criteria:
- p95 API < 250ms
- p95 chat event < 120ms
- error rate < 1%

## Phase 4: Production readiness
- Canary deployment
- DB backup + restore test
- Failover runbook
- Security review

Exit criteria:
- Recovery test valide
- Rollback en < 10 minutes
