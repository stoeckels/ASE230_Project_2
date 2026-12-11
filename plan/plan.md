---
marp: true
size: 4:3
---

# Project 2 Plan

**Submission Deadline:** December 11th

**Find the exact dates yourself** in `Canvas/Information/ASE 230 Schedule`
(HW4, HW5, Midterm 2, Project 2). The dates are not given in this file or in HW4.
Canvas is the official source for exact deadlines.

---

## Course Deadlines (from Canvas)

| Item | Due date |
|---|---|
| HW4 | October 16th |
| HW5 | November 27th |
| Midterm 2 | December 2nd |
| Project 2 | December 11th |

---

## Your Project 2 Submission Date

1. **When (Plan):** December 8th
2. **When (Actual):** TBD  
3. **Comment:** Finishing by December 8th instead of the December 11th deadline leaves a few days for Docker and GitHub Actions problems, and keeps most of the work before Midterm 2 on December 2nd.

---

## Planned API Endpoints

Project 2 re-implements your **Project 1 API** in Laravel. List the **10 resource
endpoints** you will implement. Mark Bearer-token-protected endpoints with `*`
(at least 2 required). `POST /api/login` and `POST /api/logout` are extra and do
not count toward the 10. Leave "Implemented On" blank for now — in Project 2 you
will fill in the actual date you finished each endpoint.

Example format (replace `<resources>` with **your own** resource name):

```txt
* means Bearer token required
GET /api/<resources> → Get all <resources>
GET /api/<resources>/1 → Get one <resource> by ID
POST /api/<resources> → Create a new <resource> *
PUT /api/<resources>/1 → Update a <resource> *
DELETE /api/<resources>/1 → Delete a <resource> *
```

**Do not use `students` / `courses`** (the example domain) — use your own Project 1 domain.
If you use it, **Assignment 4 is graded as 0%**.

| # | Project 1 endpoint | Laravel endpoint (`/api/...`) | Bearer | Implemented On |
|---|--------------------|-------------------------------|:---:|---|
| 1 | GET /projects | GET /api/projects |  |  |
| 2 | GET /projects/{id} | GET /api/projects/{id} |  |  |
| 3 | POST /projects | POST /api/projects |  |  |
| 4 | PUT /projects/{id} | PUT /api/projects/{id} |  |  |
| 5 | DELETE /projects/{id} | DELETE /api/projects/{id} | * |  |
| 6 | GET /projects/{project_id}/tasks | GET /api/projects/{project_id}/tasks |  |  |
| 7 | GET /tasks/{id} | GET /api/tasks/{id} |  |  |
| 8 | POST /projects/{project_id}/tasks | POST /api/projects/{project_id}/tasks |  |  |
| 9 | PUT /tasks/{id} | PUT /api/tasks/{id} |  |  |
| 10 | DELETE /tasks/{id} | DELETE /api/tasks/{id} | * |  |

---

## Planned Work

Update this table as the work changes.

| # | Work | Module | Planned | Actual |
|---|---|---|---|---|
| 1 | Rebuild the 10 endpoints in Laravel with Eloquent | 2 | November 2nd–November 6th |  |
| 2 | Sanctum login, logout, and 2 protected endpoints | 2 | November 6th–November 9th |  |
| 3 | cURL tests and HTML test client | 2 | November 9th–November 13th |  |
| 4 | Docker Compose with nginx, php, mysql | 3 | November 16th–November 20th |  |
| 5 | `setup.sh` tested in a fresh copy | 3 | November 20th–November 22nd |  |
| 6 | Hugo pages converted from Project 1 | 3 | November 30th–December 3rd |  |
| 7 | GitHub Actions publication and a second update | 3 | December 3rd–December 6th |  |

---

## Project 2 Milestones

### Milestone 1: Laravel API and Tests (Module 2)

1. **What:** All endpoints, Eloquent models, migrations, seeders, Sanctum, and both test files work on my computer.
2. **When (Plan):** November 13th  
3. **When (Actual):** TBD  
4. **Comment:** The same two-table `projects`/`tasks` design from Project 1 maps directly to two Eloquent models, and the HW4 Laravel and Sanctum scripts already pass on my Mac, so this fits before HW5 work picks up.

---

### Milestone 2: Docker and One-Command Deployment (Module 3)

1. **What:** `bash setup.sh` builds and deploys nginx, php, and mysql from a fresh copy and ends with a passing smoke test.
2. **When (Plan):** November 22nd  
3. **When (Actual):** TBD  
4. **Comment:** Docker and Docker Compose already work on my Mac, so finishing deployment by November 22nd leaves the HW5 week (due November 27th) for homework and Midterm 2 prep.

---

### Milestone 3: Hugo Site and GitHub Actions (Module 3)

1. **What:** Documentation converted to Hugo pages, built with `hugo --minify`, published through GitHub Actions, and updated a second time.
2. **When (Plan):** December 6th  
3. **When (Actual):** TBD  
4. **Comment:** Hugo is installed and my stoeckels.github.io page is already live, so after Midterm 2 (December 2nd) I only need to switch Pages to GitHub Actions and publish, which still leaves buffer before my December 8th target.

---
