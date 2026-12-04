# REST API Integration & Git Workflow (CO3)

This module demonstrates how a Python application communicates with a public REST API over HTTP, parses JSON data, handles network/data errors gracefully, and persists structured output locally—alongside standard Git and GitHub version-control workflows.

---

## 1. Core Concepts

### What is an API?
An **API (Application Programming Interface)** is a defined contract that allows two software systems to communicate. In web development, a **REST API** exposes URLs (endpoints) over HTTP/HTTPS so client programs can request or submit data without knowing the server's internal database structure.

### What is JSON?
**JSON (JavaScript Object Notation)** is a lightweight, human-readable text format for exchanging structured data as key-value pairs and arrays. Python natively converts JSON objects into dictionaries (`dict`) and JSON arrays into lists (`list`).

### How HTTP GET Works
An **HTTP GET** request retrieves a representation of a resource from a server without modifying server state:
1. The client opens an HTTPS connection to the host and sends `GET /posts/1`.
2. The server processes the request and returns a status code (such as `200 OK` on success, `404 Not Found` if missing, or `500` on server failure), response headers (`Content-Type: application/json`), and the response body.
3. The client checks the status code and parses the JSON body.

### Target Demonstration API
- **Service:** [JSONPlaceholder](https://jsonplaceholder.typicode.com/) (free fake REST API for testing and prototyping)
- **Endpoint Used:** `https://jsonplaceholder.typicode.com/posts/1`
- **Authentication:** None required (public read endpoint; no API keys or secrets are stored in this repository)

---

## 2. Files in This Directory

| File | Description |
| :--- | :--- |
| [`api_request.py`](./api_request.py) | Python script using `requests` to fetch the post, print selected fields, and save `api_response.json` with full error handling. |
| [`requirements.txt`](./requirements.txt) | Python package dependencies (`requests>=2.31.0`). |
| [`api_response.json`](./api_response.json) | Live JSON response captured from `https://jsonplaceholder.typicode.com/posts/1`. |

---

## 3. Setup & Execution Instructions

> **Host Environment Note:** Python is not currently installed on the Windows host used to build this repository (`python.exe` points to an inactive WindowsApps alias; see [`../Linux/command_outputs/toolchain_check.txt`](../Linux/command_outputs/toolchain_check.txt)). The live API endpoint was verified and saved to [`api_response.json`](./api_response.json) via `curl 8.23.0`. Run the commands below once Python 3 is installed on your machine or WSL2.

### Step 1: Create and Activate a Virtual Environment (Recommended)
```bash
cd API

# Linux / macOS / WSL2
python3 -m venv .venv
source .venv/bin/activate

# Windows PowerShell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

### Step 2: Install Dependencies
```bash
pip install -r requirements.txt
```

### Step 3: Run the Python Script
```bash
python api_request.py
```

---

## 4. Sample Response Structure

The live JSON payload returned by `https://jsonplaceholder.typicode.com/posts/1` and stored in [`api_response.json`](./api_response.json) has the following schema:

```json
{
  "userId": 1,
  "id": 1,
  "title": "sunt aut facere repellat provident occaecati excepturi optio reprehenderit",
  "body": "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"
}
```

| Field | Type | Description |
| :--- | :--- | :--- |
| `userId` | `integer` | Identifier of the author who created the post |
| `id` | `integer` | Unique identifier of the post (`1`) |
| `title` | `string` | Short title text |
| `body` | `string` | Multi-line post content |

---

## 5. Code Explanation (`api_request.py`)

1. **Constants & Path Safety:** `OUTPUT_FILE` uses `pathlib.Path(__file__).resolve().parent / "api_response.json"` so the output file always lands in `API/` even if the script is launched from the repository root (`python API/api_request.py`).
2. **`fetch_post(url, timeout)`:** Sends `requests.get(url, timeout=10)`, prints the HTTP status code, calls `response.raise_for_status()` to catch 4xx/5xx HTTP errors, and validates that `response.json()` returns a dictionary.
3. **`display_post_summary(data)`:** Uses `.get(key, 'N/A')` to safely print `id`, `userId`, `title`, and `body`.
4. **`save_json(data, output_path)`:** Writes formatted UTF-8 JSON (`indent=2`) to `api_response.json`.
5. **Exception Handling in `main()`:** Explicitly catches `Timeout`, `ConnectionError`, `HTTPError`, general `RequestException`, `ValueError`/`JSONDecodeError`, and `OSError`, printing clear diagnostics to `stderr` and returning exit code `1` on failure.

---

## 6. Git & GitHub Workflow Reference (CO3)

Standard commands used to initialize, track, commit, inspect, and publish this repository to GitHub:

```bash
# 1. Initialize a new Git repository
git init -b main

# 2. Check untracked and modified files
git status

# 3. Stage files for the next commit
git add .

# 4. Create a descriptive commit
git commit -m "Initial commit: Complete DeveloperPortfolio capstone"

# 5. Inspect commit history
git log --oneline --decorate

# 6. Link remote GitHub repository and push
git remote add origin https://github.com/RaajVerma-11/DeveloperPortfolio.git
git push -u origin main
```

**Security Practice:** Never commit `.env` files, personal access tokens, passwords, or API keys. The root [`.gitignore`](../.gitignore) excludes virtual environments, temporary artifacts, and sensitive credential files.
