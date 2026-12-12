# ASE 230 Project 2: Project Tracker

My Project 1 REST API for projects and tasks, rebuilt with Laravel, run in Docker with one command, and documented with Hugo and GitHub Actions.

## Links

- Code repository: https://github.com/stoeckels/ASE230_Project_2
- Hugo repository: https://github.com/stoeckels/stoeckels.github.io
- Published site: https://stoeckels.github.io/

## Endpoints

`*` means a Bearer token is required.

| # | Method | Endpoint | Token |
|---|---|---|:---:|
| 1 | GET | /api/projects | |
| 2 | GET | /api/projects/{id} | |
| 3 | POST | /api/projects | |
| 4 | PUT | /api/projects/{id} | |
| 5 | DELETE | /api/projects/{id} | * |
| 6 | GET | /api/projects/{id}/tasks | |
| 7 | GET | /api/tasks/{id} | |
| 8 | POST | /api/projects/{id}/tasks | |
| 9 | PUT | /api/tasks/{id} | |
| 10 | DELETE | /api/tasks/{id} | * |
| - | POST | /api/login | |
| - | POST | /api/logout | * |

Changes from Project 1:

- URLs start with `/api` and use port 8000 (was 8080).
- The token comes from `POST /api/login` (Sanctum) instead of the fixed `admin-demo-token`.
- Invalid input returns `422` (was `400`); a bad id returns `404` (was `400` for a non-numeric id).
- Errors are `{"message": "..."}` (was `{"success": false, "error": "..."}`).

## Prerequisites

- Docker Desktop (Windows: use WSL2). PHP, Composer, and MySQL are not needed.
- Tested on macOS 26.6 with Docker 29.1.3 and Docker Compose 5.0.0.
- In the containers: Laravel `^13.0`, PHP `8.4-fpm`, MySQL `8.0`.

## Start

```bash
cd code
bash setup.sh
```

The API is at `http://localhost:8000` (for example `http://localhost:8000/api/projects`).

## Demo Account

`demo@projecttracker.test` / `demo-password` (demo values only)

## Testing

```bash
bash test_curl.sh
```

Browser: `http://localhost:8000/test_client.html` (click "Log in" first)

## Stop and Reset

```bash
docker compose down        # stop
docker compose down -v     # stop and delete the database
```

## Sources and Adaptations

Course files are from the ASE 230 repository (`nkuase/ase230`). Each adapted file has a `Ref:` line at the top.

| Course file | My file | What I changed |
|---|---|---|
| Module 3 `1_Docker/4. Containerizing Laravel with Docker/run1-5-docker.sh` | `code/setup.sh` | Builds `laravel/` from my `api-src/` files; checks Docker; copies `env.example` to `.env`; writes the Laravel `.env` from the `MYSQL_*` values; runs my migrations and seeders |
| Module 3 `.../docker-compose.yml`, `.env` | `code/docker-compose.yml`, `code/env.example` | Mounts `laravel/`; my database name; no leading dot |
| Module 3 `.../docker/` (nginx, php, mysql) | `code/docker/` | Unchanged (comments only) |
| Module 2 `1_Laravel/5. Bearer Token APIs/student-api1-5/` controllers and routes | `ProjectController.php`, `TaskController.php`, `AuthController.php`, `routes/api.php` | My projects and tasks endpoints and rules; only the DELETEs and logout need a token; removed `me()` |
| Module 2 `student-api1-5/` models, migration, seeders; `2_ORM/Optional/orm-reference/` (Author/Book) | `Project.php`, `Task.php`, `User.php`, migrations, seeders | My tables and Project 1 sample data; `hasMany` / `belongsTo` |
| Module 2 `4. Models and Database/run1-4.sh`, `5. Bearer Token APIs/run1-5.sh` | `code/setup.sh` | The `.env` edit with `sed` and the file copy loop |
| Module 3 `2_Hugo/my-portfolio/` | `presentation/` | My config and pages; removed the Blog and Email links |
| Module 3 `3_Github_io/3_Github_io_Hugo_Deployment/` | `presentation/github/workflows/hugo.yml`, `presentation/gitignore` | Unchanged (comments only) |

PDFs:

- Module 2: *3. Routes and Controllers.pdf* pp. 3–7, 11; *4-1. Models and Database.pdf* pp. 7–15, 22–33; *4-2. run1-4.sh.pdf* pp. 17–22, 30–34; *5-1. Bearer Token APIs.pdf* pp. 13–22; *5-2. run1-5.sh.pdf* pp. 5–6, 10, 12; *5-3. Testing Bearer Tokens.pdf* pp. 5–13; *2. Eloquent Basics.pdf* pp. 5–6, 10; *3-1. (Optional) Advanced Migrations.pdf* pp. 6–7; *3-2. (Optional) Eloquent Relationships and Queries.pdf* pp. 3–5
- Module 3: *4-1. Containerizing Laravel with Docker.pdf* pp. 9–14, 18–43; *4-2. run1-5-docker.sh.pdf* pp. 5–22; *4-3. Testing Laravel in Docker.pdf* pp. 3, 5–13; *1. What is Hugo and Why Use It.pdf* pp. 5–6; *2. Getting Started with Hugo.pdf* pp. 5–7, 9–11; *4. Github_io_Hugo_Deployment.pdf* pp. 3–6, 11–13

Other sources:

- My Project 1: `test_curl.sh` and `test_client.html` (updated for `/api`, port 8000, and Sanctum), the sample data, and the slides converted to the Hugo API tutorial and deployment pages.
- My HW4 `plan.md`.

AI assistance: I used AI within the limits of the rubric to assist with debugging portions of the code. I am confident in both the quality of my work and my understanding of the concepts implemented throughout this project.