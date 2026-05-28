# CMS

Compliance Case Management System MVP.

This repository is the working codebase for a minimal AML compliance case management system. The MVP focuses on the core compliance workflow:

1. Import external AML alerts.
2. Create or append alerts to investigation cases.
3. Assign cases to L1, L2, L2 TL, and MLRO roles.
4. Execute controlled workflow transitions.
5. Record comments, decisions, snapshots, and append-only audit events.
6. Track SAR and offboarding outcomes.

## Planned Stack

- Backend: Java 21 LTS, Spring Boot
- Build: Maven preferred
- Database: MySQL 8.x via Docker Compose
- Migrations: Flyway
- Frontend: TBD
- Local development: Windows + WSL2 Ubuntu

## Local Database

Create a local `.env` file. Keep it on your machine only; it is ignored by Git.

```text
MYSQL_DATABASE=
MYSQL_USER=
MYSQL_PASSWORD=
MYSQL_ROOT_PASSWORD=
MYSQL_PORT=3307
```

Start MySQL:

```bash
docker compose up -d mysql
docker compose ps
```

Default local database settings:

- Database: `cms`
- User: `cms_app`
- Host port: `3307`
- Container port: `3306`
