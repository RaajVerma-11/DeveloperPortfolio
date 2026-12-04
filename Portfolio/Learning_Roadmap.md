# Structured Developer Learning Roadmap (CO4)

This roadmap outlines a progressive, hands-on path from foundational operating system literacy to backend engineering and job readiness across **Beginner**, **Intermediate**, and **Advanced** stages.

---

## Overview by Stage

| Stage | Focus Areas | Total Estimated Time |
| :--- | :--- | :--- |
| **Stage 1: Beginner** | Linux Fundamentals, Command-Line Proficiency, Bash Scripting, Git & GitHub, HTML & CSS | ~10–12 Weeks |
| **Stage 2: Intermediate** | Python Programming, APIs & JSON, JavaScript Fundamentals, Database Fundamentals, Problem-Solving & DSA | ~14–18 Weeks |
| **Stage 3: Advanced** | Backend Development, Projects & Portfolio Building, Internship & Job Preparation | ~10–14 Weeks |

---

# Stage 1: Beginner Foundations

## 1. Linux Fundamentals
- **Estimated Duration:** 2 Weeks
- **Learning Objectives:** Understand the Linux kernel, filesystem hierarchy (`/etc`, `/home`, `/var`, `/tmp`), users, groups, and file permissions.
- **Important Concepts:** Root vs. standard user (`sudo`), absolute vs. relative paths, `rwx` permission bits, standard input/output/error streams (`stdin`, `stdout`, `stderr`), package managers (`apt`).
- **Recommended Practice:** Set up Ubuntu (via WSL2 or VMware), inspect `/etc/os-release` and `/proc/meminfo`, and practice changing file permissions safely on test files.
- **Small Practical Project:** Create a **Host Audit Report** documenting OS version, CPU, RAM, disk partitions, and active network interfaces in Markdown.
- **Expected Outcome:** Comfortable navigating and administering a Linux environment without relying solely on a graphical UI.

## 2. Command-Line Proficiency
- **Estimated Duration:** 1–2 Weeks
- **Learning Objectives:** Perform daily developer tasks rapidly using shell navigation, text processing, pipes, and search tools.
- **Important Concepts:** Pipes (`|`), redirection (`>`, `>>`), `grep`, `find`, `cat`, `head`/`tail`, `wc`, `ps`, `df`, `du`, `curl`.
- **Recommended Practice:** Solve 20+ CLI exercises combining `find` + `grep` + `wc` to filter logs and inspect project directories.
- **Small Practical Project:** Build a **Log Analyzer One-Liner Sheet** that extracts error counts and unique timestamps from sample server logs.
- **Expected Outcome:** Ability to inspect files, monitor processes, and debug environment issues directly from the terminal.

## 3. Bash Scripting
- **Estimated Duration:** 2 Weeks
- **Learning Objectives:** Automate repetitive administrative workflows with reliable, readable shell scripts.
- **Important Concepts:** Shebang (`#!/usr/bin/env bash`), variables, quoting (`"$var"`), conditionals (`[[ ... ]]`), loops (`for`, `while`), functions, exit codes (`$?`), `chmod +x`, `bash -n`.
- **Recommended Practice:** Write small scripts that validate CLI arguments, handle missing directories gracefully, and avoid overwriting files.
- **Small Practical Project:** **Automated Backup & File Organizer Suite** (`backup.sh` and `file_organizer.sh`) tested on temporary directories.
- **Expected Outcome:** Confidence writing defensive Bash scripts with clear terminal feedback and error handling.

## 4. Git and GitHub
- **Estimated Duration:** 1–2 Weeks
- **Learning Objectives:** Track source code history cleanly and collaborate safely using Git and GitHub.
- **Important Concepts:** Working tree vs. staging area vs. commit history (`init`, `status`, `add`, `commit`, `log`, `diff`), `.gitignore`, branching/merging, SSH keys, pull requests.
- **Recommended Practice:** Initialize local repositories, write descriptive commit messages, intentionally practice resolving a merge conflict on a test branch, and publish to GitHub.
- **Small Practical Project:** Publish and maintain a clean **DeveloperPortfolio** repository with a structured `README.md` and `.gitignore`.
- **Expected Outcome:** Habitual, clean version control with zero accidental commits of secrets or build junk.

## 5. HTML and CSS
- **Estimated Duration:** 3–4 Weeks
- **Learning Objectives:** Build accessible, semantic, responsive web pages from scratch.
- **Important Concepts:** Semantic HTML5 tags (`header`, `main`, `section`, `article`, `footer`), forms, CSS Box Model, Flexbox, CSS Grid, responsive media queries.
- **Recommended Practice:** Recreate two clean single-page layouts (e.g., a documentation landing page and a resume layout) without CSS frameworks first.
- **Small Practical Project:** **Static Personal Bio & Project Showcase Page** hosted via GitHub Pages.
- **Expected Outcome:** Ability to structure and style clean, mobile-friendly web interfaces.

---

# Stage 2: Intermediate Core Engineering

## 6. Python Programming
- **Estimated Duration:** 4 Weeks
- **Learning Objectives:** Write idiomatic, modular Python scripts and small applications using standard library tools and virtual environments.
- **Important Concepts:** Data structures (`list`, `dict`, `set`, `tuple`), functions, modules, `venv`, `pip`, `pathlib`, file I/O, exception handling (`try`/`except`).
- **Recommended Practice:** Complete 25+ small Python exercises covering string parsing, file manipulation, and CLI tools (`argparse`).
- **Small Practical Project:** **CLI Expense or Task Tracker** that reads and writes records to a local JSON file with input validation.
- **Expected Outcome:** Solid fluency in Python syntax, debugging, and clean project packaging (`requirements.txt`).

## 7. APIs and JSON
- **Estimated Duration:** 2 Weeks
- **Learning Objectives:** Understand how client applications exchange structured data with RESTful web services over HTTP.
- **Important Concepts:** HTTP methods (`GET`, `POST`, `PUT`, `DELETE`), status codes (`2xx`, `4xx`, `5xx`), headers, query parameters, JSON schema, timeouts, error handling.
- **Recommended Practice:** Test public endpoints with `curl` first, then automate requests in Python using `requests`.
- **Small Practical Project:** **Public API Data Fetcher & Reporter** (`api_request.py`) that validates HTTP responses, handles timeouts/invalid JSON, and exports clean summaries.
- **Expected Outcome:** Readiness to integrate external web services and read API documentation independently.

## 8. JavaScript Fundamentals
- **Estimated Duration:** 3–4 Weeks
- **Learning Objectives:** Add client-side interactivity and understand asynchronous browser programming.
- **Important Concepts:** Variables (`const`/`let`), functions & arrow functions, array methods (`map`, `filter`, `reduce`), DOM manipulation, events, Promises, `async`/`await`, `fetch()`.
- **Recommended Practice:** Build small interactive UI widgets (filterable list, form validator, API data card) using vanilla JavaScript.
- **Small Practical Project:** **Interactive JSONPlaceholder Post Viewer** that fetches posts via `fetch()` and filters them live in the browser.
- **Expected Outcome:** Practical understanding of JavaScript execution, DOM updates, and async API calls.

## 9. Database Fundamentals
- **Estimated Duration:** 3 Weeks
- **Learning Objectives:** Model relational data cleanly and write accurate SQL queries.
- **Important Concepts:** Tables, primary/foreign keys, normalization (1NF–3NF), `SELECT`, `WHERE`, `JOIN`, `GROUP BY`, indexes, basic transactions, SQLite/PostgreSQL.
- **Recommended Practice:** Design a 3-table schema (Users, Projects, Tasks) in SQLite and practice multi-table joins and aggregations.
- **Small Practical Project:** **Student Project Inventory Database** queried from Python (`sqlite3`).
- **Expected Outcome:** Ability to store, query, and maintain structured persistent data reliably.

## 10. Problem-Solving and DSA
- **Estimated Duration:** 4–6 Weeks (ongoing practice)
- **Learning Objectives:** Analyze time/space complexity and solve algorithmic problems systematically.
- **Important Concepts:** Big-O notation, arrays & strings, hash maps, two pointers, sliding window, stacks & queues, recursion, trees, BFS/DFS, sorting/searching.
- **Recommended Practice:** Solve 3–5 beginner/easy problems per week (arrays, hash maps, strings) before advancing to medium tree/graph patterns, explaining your approach aloud.
- **Small Practical Project:** **Algorithm Practice Log Repository** containing documented solutions with complexity notes and unit tests.
- **Expected Outcome:** Structured problem-solving habits for technical assessments and real-world optimization.

---

# Stage 3: Advanced Application & Career Launch

## 11. Backend Development
- **Estimated Duration:** 4–5 Weeks
- **Learning Objectives:** Build, validate, document, and test a RESTful backend service.
- **Important Concepts:** Routing, request validation, HTTP status design, Flask or FastAPI (Python) / Express (Node.js), environment variables, logging, basic authentication concepts, automated endpoint tests (`pytest`).
- **Recommended Practice:** Build CRUD endpoints connected to SQLite or PostgreSQL and test every endpoint with `curl` and automated tests.
- **Small Practical Project:** **RESTful Bookmarks or Notes API** with OpenAPI/Swagger documentation, persistent database storage, and unit tests.
- **Expected Outcome:** Ability to design and ship a complete backend service from scratch.

## 12. Projects and Portfolio Building
- **Estimated Duration:** 3–4 Weeks
- **Learning Objectives:** Package technical work into clear, verifiable projects that demonstrate real engineering discipline.
- **Important Concepts:** End-to-end project scoping, clean architecture, reproducible setup instructions, architectural diagrams, live demos/screenshots, concise `README.md` storytelling.
- **Recommended Practice:** Refactor 2–3 strongest projects: add tests, clean `.gitignore`, screenshots, and clear setup guides; pin top repositories on GitHub.
- **Small Practical Project:** **Complete Public GitHub Portfolio** featuring 3 pinned, well-tested repositories with live documentation.
- **Expected Outcome:** A credible, recruiter-ready engineering showcase backed by real code.

## 13. Internship and Job Preparation
- **Estimated Duration:** 3–4 Weeks (continuous)
- **Learning Objectives:** Communicate technical competence clearly across resumes, GitHub, LinkedIn, and interviews.
- **Important Concepts:** ATS-friendly resume writing, STAR behavioral storytelling, live coding communication, debugging walkthroughs, system basics review, networking.
- **Recommended Practice:** Conduct mock technical interviews, tailor resume bullets to actual project outcomes, and apply consistently while tracking applications.
- **Small Practical Project:** **Complete Career Application Kit** (polished 1-page `Resume.pdf`, aligned GitHub & LinkedIn profiles, and 5 prepared STAR project stories).
- **Expected Outcome:** Confidence entering technical screenings and junior/intern engineering interviews.
