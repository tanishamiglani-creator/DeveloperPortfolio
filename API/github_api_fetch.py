import urllib.request
import json
from datetime import datetime, timezone

USERNAME = "tanishamiglani-creator"
URL = f"https://api.github.com/users/{USERNAME}"

req = urllib.request.Request(URL, headers={"User-Agent": "DeveloperPortfolio-CSF-Project"})
with urllib.request.urlopen(req) as response:
    status_code = response.getcode()
    data = json.loads(response.read().decode("utf-8"))

summary = {
    "fetched_at": datetime.now(timezone.utc).isoformat(),
    "http_status": status_code,
    "username": data.get("login"),
    "profile_url": data.get("html_url"),
    "public_repos": data.get("public_repos"),
    "followers": data.get("followers"),
    "following": data.get("following"),
    "created_at": data.get("created_at")
}

with open("API/github_profile_response.json", "w") as f:
    json.dump(summary, f, indent=4)

print("=== GitHub REST API Response ===")
print(json.dumps(summary, indent=4))
