# Screenshots & Evidence Checklist

This folder stores visual verification evidence across all four capstone modules (`Linux`, `ShellScripts`, `API`, `Portfolio`, and `GitHub`).

> **Captured vs. Pending Note:** `Portfolio/resume_preview.png`, `Portfolio/linkedin_profile.png`, and `GitHub/01_github_repo_created.png` are captured and verified. Because `bash`, `WSL`, `python`, and `git` CLI are not currently installed on the Windows 11 build host, terminal execution screenshots must be captured manually after installing Git for Windows (with Git Bash), Python 3, and/or Ubuntu on WSL2. Never use fabricated screenshots.

---

## Screenshot Capture Status

| Subfolder | Target Filename | What to Capture | Status |
| :--- | :--- | :--- | :--- |
| `Portfolio/` | [`resume_preview.png`](./Portfolio/resume_preview.png) | Visual rendering of `Portfolio/Resume.pdf` | **Captured** |
| `Portfolio/` | [`linkedin_profile.png`](./Portfolio/linkedin_profile.png) | Live LinkedIn profile (`Raaj Verma`, `K.R. Mangalam University`) | **Captured** |
| `Portfolio/` | `learning_roadmap_preview.png` | Rendered preview of `Portfolio/Learning_Roadmap.md` in VS Code or GitHub | Pending (Manual) |
| `GitHub/` | [`01_github_repo_created.png`](./GitHub/01_github_repo_created.png) | Created public repository `RaajVerma-11/DeveloperPortfolio` on GitHub | **Captured** |
| `GitHub/` | `02_git_init_and_log.png` | Terminal running `git status` and `git log --oneline` after committing | Pending (Manual) |
| `GitHub/` | `03_github_pushed_repo.png` | Browser view of `RaajVerma-11/DeveloperPortfolio` showing pushed files & README | Pending (Manual) |
| `Linux/` | `01_system_info_linux.png` | Terminal running `uname -a`, `lscpu`, `free -h`, `df -h` (in WSL2/Linux) | Pending (Manual) |
| `Linux/` | `02_file_and_permissions.png` | Terminal running `pwd`, `ls -la`, `chmod +x`, and permission verification | Pending (Manual) |
| `Linux/` | `03_process_and_search.png` | Terminal running `ps aux`, `find`, and `grep` | Pending (Manual) |
| `ShellScripts/` | `01_system_info_sh.png` | Executing `./system_info.sh` in Bash/WSL2 | Pending (Manual) |
| `ShellScripts/` | `02_backup_sh.png` | Executing `./backup.sh` with valid test folder and invalid path handling | Pending (Manual) |
| `ShellScripts/` | `03_file_organizer_sh.png` | Executing `./file_organizer.sh` showing extension folders and collision safety | Pending (Manual) |
| `API/` | `01_python_api_run.png` | Terminal running `python api_request.py` showing HTTP 200 & JSON summary | Pending (Manual) |
| `API/` | `02_api_response_json.png` | `API/api_response.json` open in VS Code or printed via `cat` | Pending (Manual) |

---

## How to Capture Clean Terminal & Browser Screenshots

1. **Windows Snipping Tool:** Press `Win + Shift + S` and select the terminal or browser window cleanly (avoid cropping out command prompts or status bars).
2. **Tips for Academic Submissions:**
   - Increase terminal font size slightly so text is crisp and legible.
   - Ensure no personal tokens, passwords, or unrelated desktop clutter appear in the frame.
   - Save files with the exact filenames listed above inside their corresponding subfolder.
