---
marp: true
size: 4:3
---

# Project 2 Plan

> **Example only: do not reuse the `students` / `courses` domain.**
> Use your own Project 1 domain in your `plan.md`.

**Submission Deadline:** check Canvas for the exact date.

Canvas is the official source for exact deadlines.

---

## Your Project 2 Submission Date

1. **When (Plan):** 4 days before the deadline
2. **When (Actual):** 1 day before the deadline
3. **Comment:** Planned a buffer for Docker and GitHub Actions problems. Used most of it debugging the first Pages deployment.

---

## Planned Work

Update this table as the work changes.

| # | Work | Module | Planned | Actual |
|---|---|---|---|---|
| 1 | Rebuild the 10 endpoints in Laravel with Eloquent | 2 | 2 weeks before | 2 weeks before |
| 2 | Sanctum login, logout, and 2 protected endpoints | 2 | 2 weeks before | 12 days before |
| 3 | cURL tests and HTML test client | 2 | 10 days before | 9 days before |
| 4 | Docker Compose with nginx, php, mysql | 3 | 8 days before | 8 days before |
| 5 | `setup.sh` tested in a fresh copy | 3 | 6 days before | 5 days before |
| 6 | Hugo pages converted from Project 1 | 3 | 5 days before | 4 days before |
| 7 | GitHub Actions publication and a second update | 3 | 4 days before | 1 day before |

---

## Project 2 Milestones

### Milestone 1: Laravel API and Tests

1. **What:** All endpoints, Eloquent models, migrations, seeders, Sanctum, and both test files work on my computer.
2. **When (Plan):** 9 days before the deadline
3. **When (Actual):** 9 days before the deadline
4. **Comment:** Kept my own files in `api-src/` from the start so `setup.sh` could copy them later.

---

### Milestone 2: Docker and One-Command Deployment

1. **What:** `bash setup.sh` builds and deploys the stack from a fresh copy.
2. **When (Plan):** 5 days before the deadline
3. **When (Actual):** 5 days before the deadline
4. **Comment:** Tested in a new folder after each change to `setup.sh`. Saved the deployment screenshot as soon as it worked.

---

### Milestone 3: Hugo Site and GitHub Actions

1. **What:** Documentation converted to Hugo pages, built with `hugo --minify`, published through GitHub Actions, and updated a second time.
2. **When (Plan):** 3 days before the deadline
3. **When (Actual):** 1 day before the deadline
4. **Comment:** Two days late: Pages was still set to deploy from a branch instead of GitHub Actions. Saved the Actions screenshot after the successful run.
