---
title: "Student Management API Tutorial"
date: 2026-09-15
description: "How to use the Laravel REST API: endpoints, authentication, and examples"
draft: false
---

> Format example only. Do not reuse the `students` / `courses` domain. Document your own Project 1 API.

This API manages students and courses with Laravel and MySQL. It has 10 resource endpoints:
5 for `/api/students` and 5 for `/api/courses`. The two `DELETE` endpoints require a Bearer token.
It started as a PHP API in Project 1 and now runs in Docker (see the
[deployment guide](/projects/docker-deployment/)).

## Changes from Project 1

| Project 1 (PHP) | Project 2 (Laravel) |
|---|---|
| `http://localhost:8080/students` | `http://localhost:8000/api/students` |
| Fixed token `secret-token-123` | Token from `POST /api/login` (Sanctum) |
| Plain PHP and SQL | Routes, controllers, and Eloquent models |

## Endpoints

| # | Method | Endpoint | Auth |
|---|---|---|---|
| 1 | GET | `/api/students` | none |
| 2 | GET | `/api/students/{id}` | none |
| 3 | POST | `/api/students` | none |
| 4 | PUT | `/api/students/{id}` | none |
| 5 | DELETE | `/api/students/{id}` | Bearer token |
| 6 | GET | `/api/courses` | none |
| 7 | GET | `/api/courses/{id}` | none |
| 8 | POST | `/api/courses` | none |
| 9 | PUT | `/api/courses/{id}` | none |
| 10 | DELETE | `/api/courses/{id}` | Bearer token |

## Database

Table `students`: id, name, email, major, year.
Table `courses`: id, title, code, credits.
The tables are created by migrations and filled by seeders.

## Authentication

Log in with a demo account to receive a token:

```bash
curl -X POST http://localhost:8000/api/login \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"email":"demo@example.edu","password":"demo-password"}'
```

Response:

```json
{"token": "1|abc123..."}
```

Send the token in the `Authorization` header on protected endpoints.
A missing or invalid token returns `401`.

## GET /api/students

```bash
curl -H "Accept: application/json" http://localhost:8000/api/students
```

```json
[{"id":1,"name":"Alice Johnson","email":"alice@nku.edu","major":"Computer Science","year":2}]
```

## POST /api/students

```bash
curl -X POST http://localhost:8000/api/students \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"name":"Charlie","email":"charlie@nku.edu","major":"Cybersecurity","year":1}'
```

```json
{"id":3,"message":"Student created"}
```

Invalid input (for example a missing `name`) returns `422` with the validation errors.

## DELETE /api/students/{id} (protected)

```bash
curl -X DELETE http://localhost:8000/api/students/1 \
  -H "Accept: application/json" -H "Authorization: Bearer $TOKEN"
```

Without a valid token the server returns `401` and the student is not deleted.

## The Other Endpoints

`GET`, `PUT`, and `DELETE` by id and the `/api/courses` endpoints follow the same patterns. A finished
tutorial documents **every** endpoint with a request and a response. The two documentation pages in this
example show only a few of them.

## Testing

- `code/test_curl.sh`: command line tests for all endpoints
- `http://localhost:8000/test_client.html`: browser test client for all endpoints
