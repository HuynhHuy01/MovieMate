# Cinema

Cinema is a starter repository for building a movie-ticketing and cinema-operations platform. The codebase is organized as a Laravel API plus three independent React applications:

- **Landing**: public, SEO-oriented cinema and movie pages.
- **Customer**: movie discovery, seat selection, checkout, and tickets.
- **Admin**: movies, cinemas, rooms, showtimes, pricing, and booking support.

The repository currently contains the development infrastructure, project boundaries, and setup guide. The Laravel and React starter applications are generated during the initial setup below.

## Technology

| Area | Choice |
| --- | --- |
| API | Laravel 12, PHP 8.4 |
| Web applications | React + TypeScript + Vite |
| Primary database | PostgreSQL 17 |
| Cache, sessions, queues | Valkey |
| Development email inbox | Mailpit |
| Local runtime | Docker Compose |

## Repository layout

```text
.
├── api/                    Laravel API source and database migrations
├── frontend/
│   ├── admin/              Operations and back-office application
│   ├── customer/           Customer booking application
│   └── landing/            Public marketing application
├── docker/                 API and frontend development images
├── docs/                   Architecture, product, backend, and infrastructure guides
├── scripts/                Automation and deployment helpers
├── docker-compose.yml      Local service definitions
└── Makefile                Common development commands
```

## Requirements

- Docker Engine with Docker Compose v2
- Internet access on the first setup to download images and dependencies

No host PHP, Composer, Node.js, PostgreSQL, or Valkey installation is required.

## First-time setup

Run all commands from the repository root.

```bash
cd /home/HUY/CINEMA
cp .env.example .env
docker compose build
```

### 1. Create the Laravel API

The API directory includes project-specific guidance, so Laravel is created in a temporary directory and then copied into the prepared directory.

```bash
docker compose run --rm api sh -lc 'composer create-project laravel/laravel /tmp/laravel "^12.0" && cp -a /tmp/laravel/. /var/www/'
docker compose run --rm api composer require laravel/sanctum
cp api/.env.example api/.env
docker compose run --rm api php artisan key:generate
```

`api/.env` already points to the Compose services:

```dotenv
DB_HOST=postgres
REDIS_HOST=valkey
MAIL_HOST=mailpit
```

### 2. Create the React applications

Each application receives its own Vite + React + TypeScript starter and dependencies.

```bash
docker compose run --rm frontend-admin sh -lc 'npm create vite@latest /tmp/app -- --template react-ts && cp -a /tmp/app/. /app/'
docker compose run --rm frontend-admin npm install

docker compose run --rm frontend-customer sh -lc 'npm create vite@latest /tmp/app -- --template react-ts && cp -a /tmp/app/. /app/'
docker compose run --rm frontend-customer npm install

docker compose run --rm frontend-landing sh -lc 'npm create vite@latest /tmp/app -- --template react-ts && cp -a /tmp/app/. /app/'
docker compose run --rm frontend-landing npm install
```

### 3. Start the system

```bash
make up
make migrate
```

Open the following URLs after the services are running:

| Application | URL |
| --- | --- |
| API | http://localhost:8000 |
| Landing | http://localhost:5173 |
| Customer | http://localhost:5174 |
| Admin | http://localhost:5175 |
| Mailpit inbox | http://localhost:8025 |

## Everyday commands

```bash
make up                         # Start all services in the background
make down                       # Stop services; preserves database volumes
make build                      # Rebuild Docker images
make ps                         # Show service health and status
make logs                       # Stream all service logs
make shell-api                  # Open a shell in the API container
make artisan cmd="route:list"   # Run any Laravel Artisan command
make migrate                    # Run database migrations
make test                       # Run Laravel tests
```

To install a dependency after initialization:

```bash
docker compose exec api composer require vendor/package
docker compose exec frontend-customer npm install package-name
```

## Development boundaries

The API owns validation, authorization, pricing, seat availability, booking expiry, and all database writes. Browser applications may render calculated state, but must not be the source of truth for those decisions.

Start product work in this order:

1. Staff creates venues, rooms, seat layouts, movies, and showtimes in Admin.
2. Customers browse published movies and showtimes.
3. Customers obtain a short-lived seat hold.
4. Payment confirms a booking and produces a ticket.
5. Background jobs deliver email and other side effects.

See [architecture overview](docs/architecture/overview.md), [backend conventions](docs/backend/conventions.md), and [product domains](docs/product/domains.md) before adding a feature.

## Troubleshooting

**A frontend exits with `Missing script: dev`**

The Vite application has not been initialized or its dependencies are absent. Complete step 2 above for that application.

**The API exits with `Could not open input file: artisan`**

The Laravel source has not been generated. Complete step 1 above.

**Database connection fails**

Confirm that the database is running with `make ps`, then verify `DB_HOST=postgres` in `api/.env`. From the host machine, the default PostgreSQL port is `5432`.

**Reset local data**

The following command permanently deletes the local PostgreSQL and Valkey volumes. Use it only when you intentionally want a clean environment.

```bash
docker compose down -v
```

