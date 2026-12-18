#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INDEX_HTML="$ROOT_DIR/index.html"

if [[ ! -f "$INDEX_HTML" ]]; then
  echo "[FAIL] Missing $INDEX_HTML"
  exit 1
fi

echo "==> Checking HTML structure & DOM ID references..."
TMP_JS="$(mktemp /tmp/place_with_floor_verify.XXXXXX.js)"
trap 'rm -f "$TMP_JS"' EXIT

python3 - "$INDEX_HTML" "$TMP_JS" <<'PY'
import re, sys

index_path, tmp_js_path = sys.argv[1], sys.argv[2]
with open(index_path, "r", encoding="utf-8") as f:
    html = f.read()

scripts = re.findall(r"<script>(.*?)</script>", html, re.S)
if not scripts:
    print("[FAIL] No inline <script> block found in index.html")
    sys.exit(1)

first_script_pos = html.find("<script>")
markup = html[:first_script_pos]
combined_js = "\n".join(scripts)

html_ids = set(re.findall(r'\bid="([^"]+)"', markup))
js_ids = set(re.findall(r'getElementById\(\s*["\']([^"\']+)["\']\s*\)', combined_js))
missing_ids = sorted(js_ids - html_ids)

if missing_ids:
    print(f"[FAIL] Missing HTML element IDs referenced by JS: {missing_ids}")
    sys.exit(1)

print(f"[OK] DOM ID audit passed ({len(js_ids)} JS references matched across {len(html_ids)} HTML IDs)")

with open(tmp_js_path, "w", encoding="utf-8") as out:
    out.write(combined_js)
PY

echo "==> Checking JavaScript syntax..."
if command -v node >/dev/null 2>&1; then
  node --check "$TMP_JS"
  echo "[OK] JavaScript syntax valid (verified with node)"
elif [[ -x "/System/Library/Frameworks/JavaScriptCore.framework/Versions/A/Helpers/jsc" ]]; then
  python3 - "$TMP_JS" <<'PY'
import subprocess, sys, tempfile, os
with open(sys.argv[1], "r", encoding="utf-8") as f:
    src = f.read()
fd, wrapper = tempfile.mkstemp(suffix=".js")
try:
    with os.fdopen(fd, "w", encoding="utf-8") as w:
        w.write("new Function(" + repr(src) + ");\nprint('SYNTAX_OK');\n")
    res = subprocess.run(
        ["/System/Library/Frameworks/JavaScriptCore.framework/Versions/A/Helpers/jsc", wrapper],
        capture_output=True, text=True
    )
    if res.returncode != 0 or "SYNTAX_OK" not in res.stdout:
        print(res.stdout, res.stderr)
        sys.exit(1)
finally:
    os.unlink(wrapper)
PY
  echo "[OK] JavaScript syntax valid (verified with macOS JavaScriptCore)"
else
  echo "[WARN] Neither node nor macOS jsc found; skipping JS syntax parse"
fi

echo "==> All checks passed!"
