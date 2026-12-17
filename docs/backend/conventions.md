# Backend conventions

Use versioned API routes under `api/routes/api.php`, beginning with `/api/v1`.

Suggested resource boundaries:

```text
GET    /api/v1/movies
GET    /api/v1/movies/{movie}
GET    /api/v1/showtimes
POST   /api/v1/seat-holds
POST   /api/v1/bookings
GET    /api/v1/tickets/{ticket}
```

Admin commands belong under `/api/v1/admin` and must be protected by server-side role or policy checks. Request validation belongs in Form Requests, authorization in policies/Form Requests, and response shaping in API Resources.

