# Architecture overview

## Applications

The repository separates user experiences by responsibility, not merely by route:

- `frontend/landing`: public content, cinema discovery, SEO-oriented pages.
- `frontend/customer`: authenticated customer journey: movie selection, seats, checkout, tickets.
- `frontend/admin`: staff operations: catalogue, cinema rooms, schedules, prices and booking support.
- `api`: the sole owner of policies, transaction boundaries, persistent data and integrations.

## Initial domains

Keep business code grouped by domain under `api/app/Domain` once Laravel is initialized:

```text
Domain/
├── Identity/       users, roles and authentication
├── Catalog/        movies, genres, ratings and media
├── Venue/          cinemas, rooms and seat layouts
├── Showtime/       screenings, availability and price rules
├── Booking/        seat holds, orders, tickets and payments
└── Notification/   email and customer messages
```

Controllers should translate HTTP requests only. Put booking availability and seat-hold rules in application/domain services; perform seat allocation and order confirmation in database transactions.

## Data and asynchronous work

- PostgreSQL is the system of record.
- Valkey backs cache, sessions and Laravel queues.
- Queue only side effects: notifications, ticket PDFs, external payment reconciliation and media work.
- Do not make a successful payment depend on an email or notification job completing.

## Ownership rules

The browser may calculate display state but must not decide price, seat availability, booking expiry, or staff permissions. The API validates all of those again at command time.

