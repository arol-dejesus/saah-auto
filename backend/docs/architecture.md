# Saah Auto Backend Architecture (Node)

## 1. Target
- Fluide sur mobile
- Stable en production
- Support de 10k utilisateurs connectes simultanement

## 2. Stack
- API: Fastify + TypeScript
- DB: PostgreSQL + Prisma
- Cache/Presence/RateLimit: Redis
- Async jobs: BullMQ
- Real-time chat: Socket.IO (Redis adapter)
- Media: S3/R2 + CDN
- Infra: Docker + autoscaling

## 3. Module boundaries
- `auth`: login, refresh token, role claims
- `users`: profile, role-based access
- `listings`: CRUD annonces, moderation status
- `chat`: conversations/messages
- `notifications`: push + in-app feed
- `admin`: verifications, pending listings, users moderation

## 4. Performance rules
- Pagination obligatoire sur toutes les listes
- Aucun endpoint sans index associe
- Cache Redis sur endpoints chauds (feed, profile, counts)
- P95 HTTP cible: < 250 ms
- P95 chat event cible: < 120 ms

## 5. 10k concurrent strategy
- Instances API stateless (scale horizontal)
- Socket.IO en mode multi-instance avec Redis adapter
- Postgres read replicas pour lecture intensive
- Jobs lourds hors chemin critique via BullMQ
- Media servi uniquement depuis CDN

## 6. Operational requirements
- Logs JSON + tracing + metrics
- Health checks + readiness checks
- Rate limit + anti-abuse per IP/user
- Canary rollout + rollback rapide

## 7. Security baseline
- JWT access court + refresh token rotation
- RBAC strict BUYER/SELLER/ADMIN
- Validation zod sur tous les payloads
- Hash mots de passe (argon2/bcrypt)
- Audit logs sur actions admin
