import sys
import requests

url = sys.argv[1] if len(sys.argv) > 1 else "https://example.org/"
try:
    response = requests.get(url, timeout=10)
except requests.RequestException as error:
    sys.exit(f"GET failed: {error}")
print("Response code:", response.status_code)
response.raise_for_status()
