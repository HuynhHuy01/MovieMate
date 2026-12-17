# Local development

Copy `.env.example` to `.env`, generate the Laravel and Vite applications as described in the root README, then run `make up`.

Use Compose DNS names from containers:

```dotenv
DB_CONNECTION=pgsql
DB_HOST=postgres
DB_PORT=5432
DB_DATABASE=cinema
DB_USERNAME=cinema
DB_PASSWORD=secret

REDIS_HOST=valkey
MAIL_MAILER=smtp
MAIL_HOST=mailpit
MAIL_PORT=1025
```

Mailpit is available at `http://localhost:8025` by default.

