"""
API Request Demonstration (CO3)
-------------------------------
Fetches a sample post from the public JSONPlaceholder REST API using an HTTP GET
request, displays selected fields, and saves the complete JSON response to
api_response.json.
"""

import json
import sys
from pathlib import Path
import requests

API_URL = "https://jsonplaceholder.typicode.com/posts/1"
OUTPUT_FILE = Path(__file__).resolve().parent / "api_response.json"
REQUEST_TIMEOUT_SECONDS = 10


def fetch_post(url: str, timeout: int = REQUEST_TIMEOUT_SECONDS) -> dict:
    """Send an HTTP GET request and return the parsed JSON payload."""
    print(f"[INFO] Sending GET request to: {url}")
    response = requests.get(url, timeout=timeout)
    print(f"[INFO] HTTP Status Code: {response.status_code}")

    # Raise an HTTPError for 4xx or 5xx responses
    response.raise_for_status()

    # Parse response body as JSON (raises ValueError/JSONDecodeError if invalid)
    data = response.json()
    if not isinstance(data, dict):
        raise ValueError("Expected a JSON object from the API response.")
    return data


def save_json(data: dict, output_path: Path) -> None:
    """Write formatted JSON data to disk using UTF-8 encoding."""
    with output_path.open("w", encoding="utf-8") as file:
        json.dump(data, file, indent=2, ensure_ascii=False)
        file.write("\n")


def display_post_summary(data: dict) -> None:
    """Print selected fields from the API response in a readable layout."""
    print("\n--- Selected API Response Fields ---")
    print(f"Post ID : {data.get('id', 'N/A')}")
    print(f"User ID : {data.get('userId', 'N/A')}")
    print(f"Title   : {data.get('title', 'N/A')}")
    print(f"Body    :\n{data.get('body', 'N/A')}")
    print("------------------------------------\n")


def main() -> int:
    try:
        post_data = fetch_post(API_URL)
        display_post_summary(post_data)
        save_json(post_data, OUTPUT_FILE)
        print(f"[SUCCESS] Complete API response saved to: {OUTPUT_FILE}")
        return 0

    except requests.exceptions.Timeout:
        print(
            f"[ERROR] Request timed out after {REQUEST_TIMEOUT_SECONDS} seconds.",
            file=sys.stderr,
        )
    except requests.exceptions.ConnectionError as exc:
        print(
            f"[ERROR] Network connection failed while reaching {API_URL}: {exc}",
            file=sys.stderr,
        )
    except requests.exceptions.HTTPError as exc:
        status = exc.response.status_code if exc.response is not None else "unknown"
        print(f"[ERROR] HTTP request returned error status {status}: {exc}", file=sys.stderr)
    except requests.exceptions.RequestException as exc:
        print(f"[ERROR] Unexpected request failure: {exc}", file=sys.stderr)
    except (ValueError, json.JSONDecodeError) as exc:
        print(f"[ERROR] Failed to parse valid JSON from response: {exc}", file=sys.stderr)
    except OSError as exc:
        print(f"[ERROR] Failed to write output file '{OUTPUT_FILE}': {exc}", file=sys.stderr)

    return 1


if __name__ == "__main__":
    sys.exit(main())
