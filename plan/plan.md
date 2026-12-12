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
2. **When (Actual):** December 11th
3. **Comment:** I finished on time for the due date but after my plan. This was a tough semester, especially towards the end. Some things get pushed aside when the workload is high, and this was one of those things. It also doesn't help that I'm a serial procrastinator on top of the workload, but I do manage to get things done when I need to. I guess I need to operate under a decent amount of stress to actually get going. Thankfully I didn't find it that difficult since I was working on a lot of familiar information from Project 1. But I do plan to better structure my coursework in the future. I hope you have a good winter! Also, I think I'll end up in another one of your courses in fall next year, so see you there!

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
| 1 | GET /projects | GET /api/projects |  | December 11th |
| 2 | GET /projects/{id} | GET /api/projects/{id} |  | December 11th |
| 3 | POST /projects | POST /api/projects |  | December 11th |
| 4 | PUT /projects/{id} | PUT /api/projects/{id} |  | December 11th |
| 5 | DELETE /projects/{id} | DELETE /api/projects/{id} | * | December 11th |
| 6 | GET /projects/{project_id}/tasks | GET /api/projects/{project_id}/tasks |  | December 11th |
| 7 | GET /tasks/{id} | GET /api/tasks/{id} |  | December 11th |
| 8 | POST /projects/{project_id}/tasks | POST /api/projects/{project_id}/tasks |  | December 11th |
| 9 | PUT /tasks/{id} | PUT /api/tasks/{id} |  | December 11th |
| 10 | DELETE /tasks/{id} | DELETE /api/tasks/{id} | * | December 11th |

---

## Planned Work

Update this table as the work changes.

| # | Work | Module | Planned | Actual |
|---|---|---|---|---|
| 1 | Rebuild the 10 endpoints in Laravel with Eloquent | 2 | November 2nd–November 6th | December 11th |
| 2 | Sanctum login, logout, and 2 protected endpoints | 2 | November 6th–November 9th | December 11th |
| 3 | cURL tests and HTML test client | 2 | November 9th–November 13th | December 11th |
| 4 | Docker Compose with nginx, php, mysql | 3 | November 16th–November 20th | December 11th |
| 5 | `setup.sh` tested in a fresh copy | 3 | November 20th–November 22nd | December 11th |
| 6 | Hugo pages converted from Project 1 | 3 | November 30th–December 3rd | December 11th |
| 7 | GitHub Actions publication and a second update | 3 | December 3rd–December 6th | December 11th |

---

## Project 2 Milestones

### Milestone 1: Laravel API and Tests (Module 2)

1. **What:** All endpoints, Eloquent models, migrations, seeders, Sanctum, and both test files work on my computer.
2. **When (Plan):** November 13th  
3. **When (Actual):** December 11th
4. **Comment:** This was fairly straightforward from Project 1 to Project 2.

---

### Milestone 2: Docker and One-Command Deployment (Module 3)

1. **What:** `bash setup.sh` builds and deploys nginx, php, and mysql from a fresh copy and ends with all three containers healthy.
2. **When (Plan):** November 22nd  
3. **When (Actual):** December 11th
4. **Comment:** This was the hardest part but I did have a lot of help from the course so it wasn't that bad.

---

### Milestone 3: Hugo Site and GitHub Actions (Module 3)

1. **What:** Documentation converted to Hugo pages, built with `hugo --minify`, published through GitHub Actions, and updated a second time.
2. **When (Plan):** December 6th  
3. **When (Actual):** December 11th
4. **Comment:** Hugo is a really nice tool and I'm surprised I haven't heard about it or used it before but I'm glad I did!

---
