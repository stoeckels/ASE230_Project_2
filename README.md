# Project 2 Example Submission

> [!WARNING]
> **Format reference only.** Do **not** use the `students` / `courses` domain below
> for your own Project 2. Use the API domain from your own Project 1. Reusing the example
> domain gives **0% for Project 2 Laravel REST API**.

> [!NOTE]
> **Incomplete learning example.** This folder shows how a Project 2 submission can be organized and
> documented. The implementation files (`setup.sh`, the Docker files, the Laravel files in
> `api-src/`, and the tests) are intentionally omitted and marked with TODOs. Running `setup.sh`
> here stops with an error. The README below, the Hugo pages, and the plan illustrate a finished
> project; they do not show that this code works. Your README must describe your own **verified**
> implementation.

This example describes a Project 2 submission that rebuilds a 10-endpoint Project 1 API in Laravel,
deploys it with Docker and NGINX through one script, and publishes its documentation with Hugo and
GitHub Actions.

## Structure

```
submission_example/
├── code/
│   ├── setup.sh
│   ├── docker-compose.yml
│   ├── env.example
│   ├── docker/
│   │   ├── nginx/nginx.conf
│   │   ├── php/Dockerfile
│   │   └── mysql/Dockerfile
│   ├── api-src/
│   │   ├── README.md
│   │   ├── routes/api.php
│   │   ├── app/Http/Controllers/Api/AuthController.php
│   │   └── public/test_client.html
│   └── test_curl.sh
├── presentation/
│   ├── README.md
│   ├── hugo.toml
│   └── content/
│       ├── _index.md
│       ├── about.md
│       └── projects/
│           ├── _index.md
│           ├── api-tutorial.md
│           └── docker-deployment.md
├── plan/
│   └── plan.md
├── README.md
└── project2_rubric_example.md
```

Files that a finished submission also contains but this example omits:

- `code/api-src/`: models, migrations, seeders, and the other controllers.
- `presentation/`: `layouts/`, `static/` (CSS and screenshots), `gitignore`, and `github/workflows/hugo.yml` (no leading dots in the ZIP). Take the layouts and the workflow from the Module 3 examples and cite them.
- Generated folders that are **not** submitted: `code/laravel/` and `presentation/public/`.

## Endpoints

All resource endpoints are under `/api`. Login and logout are extra endpoints required for Sanctum.

| # | Method | Endpoint | Auth |
|---|---|---|---|
| 1 | GET | /api/students | public |
| 2 | GET | /api/students/{id} | public |
| 3 | POST | /api/students | public |
| 4 | PUT | /api/students/{id} | public |
| 5 | DELETE | /api/students/{id} | Bearer token |
| 6 | GET | /api/courses | public |
| 7 | GET | /api/courses/{id} | public |
| 8 | POST | /api/courses | public |
| 9 | PUT | /api/courses/{id} | public |
| 10 | DELETE | /api/courses/{id} | Bearer token |
| - | POST | /api/login | public (returns a token) |
| - | POST | /api/logout | Bearer token |

## How to Run

Prerequisites: Docker Desktop (Windows: use WSL2/Ubuntu); state the exact version you tested. PHP, Composer, and MySQL are **not** needed on your computer.

### Step 1: Build and Deploy with One Command

From the **`code/`** directory:

```bash
bash setup.sh
```

`setup.sh` copies `env.example` to `code/.env`, builds the images, creates the Laravel project in `code/laravel/`, copies the files from `api-src/`, starts nginx, php, and mysql, and runs the migrations and seeders. It ends by printing the API URL. It is safe to run again.

During development, create Laravel files in `code/laravel/` if you use `php artisan make:...`, then copy each completed file to the matching path in `code/api-src/`. `api-src/` is the submitted source of truth; files left only in generated `laravel/` disappear from a fresh setup.

This example uses the course-compatible versions: Laravel `^13.0`, PHP `8.4-fpm`, and MySQL `8.0`. A finished submission pins these versions instead of using unversioned `latest` images.

The API is now available at `http://localhost:8000/api/`.

### Step 2: Run Tests

- **Automated cURL tests** (from `code/`):
  ```bash
  bash test_curl.sh
  ```
- **Browser test client**: open the following address in your browser:
  ```text
  http://localhost:8000/test_client.html
  ```
  > [!WARNING]
  > **Never** open `test_client.html` directly from your file manager (`file:///...`). Always access it through `http://localhost:8000/test_client.html` while the stack is running.

Demo account for the login endpoint: `demo@example.edu` / `demo-password` (local classroom use only).

### Step 3: Stop and Reset

```bash
docker compose down        # stop; the database is kept
docker compose down -v     # stop and DELETE the database
```

## Documentation Site

The documentation is a Hugo site in `presentation/`, published through GitHub Actions.

- Code repository: `https://github.com/example-user/ase230-project2`
- Hugo repository: `https://github.com/example-user/example-user.github.io`
- Published site: `https://example-user.github.io/`

Local preview and build (from `presentation/`):

```bash
hugo server -D      # preview, including drafts
hugo --minify       # build exactly what is published (no drafts)
```

## Sources and Adaptations

This section is required. For each course file you adapted, say what you changed.

| Source | What I adapted | What I changed |
|---|---|---|
| Module 2 `1_Laravel/5. Bearer Token APIs/run1-5.sh` | Step order of the setup script | Builds my own API from `api-src/`; copies `env.example` to `code/.env` |
| Module 3 `1_Docker/4. Containerizing Laravel with Docker` | Compose and Docker files | Own service settings, demo environment values, healthcheck |
| Module 3 `2_Hugo/my-portfolio` | Hugo layouts and CSS | Own pages and content |
| Module 3 `3_Github_io/3_Github_io_Hugo_Deployment` | `hugo.yml` workflow | Only repository-specific settings |

Other sources and AI assistance used: list them here.
