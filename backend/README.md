# Saah Auto Backend (Node + Fastify)

Backend starter pour l'application Flutter Saah Auto.

## Quick start
1. Copier les variables:
   - `cp .env.example .env`
2. Lancer les dependances locales:
   - `docker compose up -d`
3. Installer les packages:
   - `npm install`
4. Generer Prisma client:
   - `npm run prisma:generate`
5. Creer les migrations:
   - `npm run prisma:migrate`
6. Lancer le backend:
   - `npm run dev`

## Base URL
- `http://localhost:8080`

## Endpoints initiaux
- `GET /v1/health`
- `POST /v1/auth/login`
- `POST /v1/auth/refresh`
- `GET /v1/users/me` (auth)
- `GET /v1/listings`
- `POST /v1/listings` (SELLER/ADMIN)
- `GET /v1/chat/conversations` (auth)
- `POST /v1/chat/messages` (auth)

## Notes importantes
- Plusieurs routes sont volontairement en mode starter (TODO) pour brancher la vraie persistence/metier.
- Le schema Prisma couvre deja users, seller profile, listings, chat, notifications.
- Le document `docs/architecture.md` contient les regles pour viser 10k connexions simultanees.
