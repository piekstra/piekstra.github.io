"""Every inline script runs only if its page's Content-Security-Policy names its hash: check that each does."""
import base64
import hashlib
import pathlib
import re
import sys

bad = []
for page in sorted(pathlib.Path("site").rglob("*.html")):
    text = page.read_text(encoding="utf-8")
    policy = re.search(r'http-equiv="Content-Security-Policy" content="([^"]*)"', text)
    if not policy or "'unsafe-inline'" in policy[1]:
        continue
    for script in re.findall(r"<script>(.*?)</script>", text, re.S):
        want = "sha256-" + base64.b64encode(hashlib.sha256(script.encode()).digest()).decode()
        if want not in policy[1]:
            bad.append(f"{page}: the policy blocks its script; it needs '{want}'")
print("\n".join(bad), end="\n" if bad else "")
sys.exit(bool(bad))
