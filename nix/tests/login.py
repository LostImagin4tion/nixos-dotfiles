"""Exercise the real PAM login and spawn flow in the test VM."""
import time

import requests

base = "http://127.0.0.1:8000"
for user, status in (("bob", 403), ("alice", 302)):
    session = requests.Session()
    login = base + "/hub/login"
    session.get(login, timeout=10).raise_for_status()
    response = session.post(
        login,
        data={"username": user, "password": "vm-only", "_xsrf": session.cookies["_xsrf"]},
        allow_redirects=False,
        timeout=10,
    )
    assert response.status_code == status, (user, response.status_code)

session.get(base + "/hub/spawn", timeout=60).raise_for_status()
# Follow the user server's OAuth redirect in the browser before using its API.
lab = base + "/user/alice/lab"
for _ in range(30):
    response = session.get(lab, headers={"Sec-Fetch-Mode": "navigate"}, timeout=15)
    if response.ok and response.url == lab:
        break
    time.sleep(1)
else:
    raise RuntimeError(f"JupyterLab failed to start, HTTP {response.status_code}")

xsrf = session.cookies.get("_xsrf", path="/user/alice/")
response = session.get(
    base + "/user/alice/api/kernelspecs",
    headers={"Referer": lab, "X-XSRFToken": xsrf},
    timeout=15,
)
response.raise_for_status()
assert "python3" in response.json()["kernelspecs"]
