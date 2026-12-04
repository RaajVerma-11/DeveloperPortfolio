# Beginner Developer Ecosystem Portfolio

A structured, submission-ready semester capstone demonstrating foundational software engineering workflows across **Linux administration (CO1)**, **Bash shell automation (CO2)**, **Python REST API integration and Git/GitHub version control (CO3)**, and **professional career portfolio design (CO4)**.

---

## Project Overview

Modern software engineers rarely write isolated code—they navigate Unix-like terminals, automate repetitive system tasks with shell scripts, integrate external services via HTTP/JSON APIs, manage changes cleanly with Git, and present their work professionally. **DeveloperPortfolio** brings all four pillars together in one organized, documented repository.

### Assignment Objectives
- **CO1 — Linux & System Documentation:** Audit host hardware/OS specifications and document core Linux commands across 10 administration categories with genuine diagnostic outputs.
- **CO2 — Shell Scripting Automation:** Build modular, defensive Bash scripts for system reporting, timestamped directory backups, and collision-safe file organization.
- **CO3 — Git, GitHub & API Integration:** Consume a public REST API with Python (`requests`), validate HTTP/JSON responses safely, persist structured JSON output, and follow clean Git workflows.
- **CO4 — Professional Portfolio:** Produce an ATS-friendly Markdown + PDF resume, a 3-stage learning roadmap, and actionable LinkedIn and GitHub profile guides.

---

## Repository Structure

```text
DeveloperPortfolio/
├── .gitignore
├── FINAL_CHECKLIST.md
├── README.md
├── Linux/
│   ├── system_profile.md
│   ├── linux_commands.md
│   ├── system_documentation.md
│   └── command_outputs/
│       ├── directory_listing.txt
│       ├── identity_and_pwd.txt
│       ├── loopback_ping.txt
│       ├── network_interfaces.txt
│       ├── processes_sample.txt
│       ├── storage_info.txt
│       ├── system_specs.txt
│       └── toolchain_check.txt
├── ShellScripts/
│   ├── system_info.sh
│   ├── backup.sh
│   ├── file_organizer.sh
│   ├── README.md
│   └── outputs/
│       ├── EXECUTION_PENDING.txt
│       └── static_audit_windows.txt
├── API/
│   ├── api_request.py
│   ├── api_response.json
│   ├── requirements.txt
│   └── README.md
├── Portfolio/
│   ├── Resume.md
│   ├── Resume.pdf
│   ├── Learning_Roadmap.md
│   ├── LinkedIn_Profile_Guide.md
│   └── GitHub_Profile_Guide.md
└── Screenshots/
    ├── SCREENSHOT_CHECKLIST.md
    ├── Linux/
    ├── ShellScripts/
    ├── API/
    ├── Portfolio/
    │   ├── linkedin_profile.png
    │   └── resume_preview.png
    └── GitHub/
        └── 01_github_repo_created.png
```

---

## Module Breakdown (CO1 – CO4)

| Module | Directory | Deliverables & Highlights |
| :--- | :--- | :--- |
| **Q1: Linux & System Docs (CO1)** | [`Linux/`](./Linux/) | Host profile ([`system_profile.md`](./Linux/system_profile.md)), **26 Linux commands** across 10 categories ([`linux_commands.md`](./Linux/linux_commands.md)), technical report ([`system_documentation.md`](./Linux/system_documentation.md)), and 8 genuine host diagnostic files in [`command_outputs/`](./Linux/command_outputs/). |
| **Q2: Shell Scripts (CO2)** | [`ShellScripts/`](./ShellScripts/) | Three Bash scripts ([`system_info.sh`](./ShellScripts/system_info.sh), [`backup.sh`](./ShellScripts/backup.sh), [`file_organizer.sh`](./ShellScripts/file_organizer.sh)) with input validation, error handling, and usage guide ([`ShellScripts/README.md`](./ShellScripts/README.md)). |
| **Q3: API & Git/GitHub (CO3)** | [`API/`](./API/) | Python HTTP GET client ([`api_request.py`](./API/api_request.py)), pinned dependencies ([`requirements.txt`](./API/requirements.txt)), live JSONPlaceholder payload ([`api_response.json`](./API/api_response.json)), and API/Git guide ([`API/README.md`](./API/README.md)). |
| **Q4: Professional Portfolio (CO4)** | [`Portfolio/`](./Portfolio/) | Markdown resume ([`Resume.md`](./Portfolio/Resume.md)), 1-page ATS-friendly PDF ([`Resume.pdf`](./Portfolio/Resume.pdf)), 13-topic roadmap ([`Learning_Roadmap.md`](./Portfolio/Learning_Roadmap.md)), plus [`LinkedIn_Profile_Guide.md`](./Portfolio/LinkedIn_Profile_Guide.md) and [`GitHub_Profile_Guide.md`](./Portfolio/GitHub_Profile_Guide.md). |

---

## Technologies & Skills Demonstrated

- **Operating System Diagnostics:** Host OS/kernel profiling, CPU/RAM inspection, NTFS storage reporting, network interface auditing, and Windows-to-Linux CLI mapping.
- **Linux Administration Concepts:** File/directory operations (`ls`, `mkdir`, `touch`, `cp`, `mv`, `rm`, `cat`), navigation (`pwd`, `cd`), permissions (`chmod`, `chown`), user identity (`whoami`, `id`), process control (`ps`, `kill`), monitoring (`uname`, `top`, `free`), networking (`ip`, `ping`, `curl`), package management (`apt`), search (`find`, `grep`), and disk reporting (`df`, `du`).
- **Bash Shell Scripting:** Defensive quoting, directory/readability checks, recursion guards during backups, timestamped target directories, lowercase extension sorting, `no_extension/` handling, and non-destructive collision renaming (`_1`, `_2`, ...).
- **Python & REST APIs:** `requests.get()` with timeout enforcement, `raise_for_status()`, structured `try`/`except` error handling (`Timeout`, `ConnectionError`, `HTTPError`, `JSONDecodeError`, `OSError`), `pathlib`, and UTF-8 JSON persistence.
- **Version Control & Documentation:** `.gitignore` secret hygiene, structured Markdown technical writing, and reproducible execution guides.

---

## API Integration Explanation

[`API/api_request.py`](./API/api_request.py) sends an HTTPS `GET` request to the public test endpoint `https://jsonplaceholder.typicode.com/posts/1` with a 10-second timeout, verifies the HTTP status code, parses the JSON payload, prints `id`, `userId`, `title`, and `body` to the console, and writes the full JSON object to [`API/api_response.json`](./API/api_response.json). Full setup instructions and code walkthroughs are in [`API/README.md`](./API/README.md).

---

## Git and GitHub Workflow

Initialize, commit, and publish this repository cleanly from your local machine once Git is installed:

```bash
cd DeveloperPortfolio
git init -b main
git status
git add .
git commit -m "Initial commit: Complete DeveloperPortfolio capstone"
git log --oneline
git remote add origin https://github.com/RaajVerma-11/DeveloperPortfolio.git
git push -u origin main
```

---

## Installation & How to Run

### Prerequisites
- **Linux / WSL2 / Git Bash** (to execute the `.sh` scripts)
- **Python 3.10+** and `pip` (to run `API/api_request.py`)
- **Git** (for version control and GitHub publishing)

### Running the Shell Scripts (CO2)
```bash
cd ShellScripts
chmod +x system_info.sh backup.sh file_organizer.sh
bash -n system_info.sh && bash -n backup.sh && bash -n file_organizer.sh

./system_info.sh
./backup.sh /path/to/source_dir ./outputs/test_backups
./file_organizer.sh /path/to/messy_dir
```
See [`ShellScripts/README.md`](./ShellScripts/README.md) for safe temporary test commands.

### Running the Python API Project (CO3)
```bash
cd API
python -m venv .venv
# Linux/macOS: source .venv/bin/activate
# Windows PowerShell: .\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python api_request.py
```

---

## Portfolio, Roadmap & Screenshots

- **Resume:** [`Portfolio/Resume.md`](./Portfolio/Resume.md) | [`Portfolio/Resume.pdf`](./Portfolio/Resume.pdf)
- **Learning Roadmap:** [`Portfolio/Learning_Roadmap.md`](./Portfolio/Learning_Roadmap.md) (Beginner, Intermediate, and Advanced stages covering 13 topics)
- **Profile Guides:** [`Portfolio/LinkedIn_Profile_Guide.md`](./Portfolio/LinkedIn_Profile_Guide.md) | [`Portfolio/GitHub_Profile_Guide.md`](./Portfolio/GitHub_Profile_Guide.md)
- **Screenshots:** [`Screenshots/Portfolio/resume_preview.png`](./Screenshots/Portfolio/resume_preview.png), [`Screenshots/Portfolio/linkedin_profile.png`](./Screenshots/Portfolio/linkedin_profile.png), and [`Screenshots/GitHub/01_github_repo_created.png`](./Screenshots/GitHub/01_github_repo_created.png) are captured; remaining terminal screenshots are tracked in [`Screenshots/SCREENSHOT_CHECKLIST.md`](./Screenshots/SCREENSHOT_CHECKLIST.md).
- **Public Repository URL:** [github.com/RaajVerma-11/DeveloperPortfolio](https://github.com/RaajVerma-11/DeveloperPortfolio) (created and ready for `git push -u origin main`).
- **Submission Status:** See [`FINAL_CHECKLIST.md`](./FINAL_CHECKLIST.md) for verified checks and pending local steps.

---

## Learning Outcomes & Future Improvements

### Key Learning Outcomes
- Translating system diagnostics accurately across Windows and Linux environments without fabricating unavailable outputs.
- Writing defensive Bash scripts that validate user input and protect against accidental data loss or file overwrites.
- Implementing resilient REST API requests in Python with explicit exception handling.
- Structuring technical documentation, resumes, and developer profiles clearly for academic and industry review.

### Future Improvements
- Add automated `bats` (Bash Automated Testing System) and `pytest` unit test suites with GitHub Actions CI.
- Extend `api_request.py` to accept endpoint arguments via `argparse` and export CSV/Markdown summaries.
- Deploy an interactive HTML/CSS portfolio landing page using GitHub Pages.
