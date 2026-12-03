#!/bin/sh
# Builds directory/xcortex — the version submitted to the Claude plugin directory — from plugins/xcortex.
# The directory accepts hooks, scripts and fields such as "network" only from Verified organizations, so this copy is the
# connector + skills only; our own marketplace keeps plugins/xcortex (with the reminder hook).
# README: <!-- full -->…<!-- /full --> blocks are dropped and <!-- directory … --> blocks uncommented.
# Usage: ./build-directory.sh          rebuild directory/xcortex
#        ./build-directory.sh --check  fail if directory/xcortex is out of date (run by v2/deploy/test-static.sh)
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
mkdir -p "$out/xcortex"
(cd plugins/xcortex && tar cf - --exclude=./hooks --exclude=./scripts .) | (cd "$out/xcortex" && tar xf -)
python3 -I - "$out/xcortex" <<'PY'
import json, re, sys, os
d = sys.argv[1]
p = os.path.join(d, '.claude-plugin', 'plugin.json')
m = json.load(open(p, encoding='utf-8'))
m.pop('network', None)
open(p, 'w', encoding='utf-8').write(json.dumps(m, indent=2, ensure_ascii=False) + '\n')
r = os.path.join(d, 'README.md')
s = open(r, encoding='utf-8').read()
s = re.sub(r'<!-- full -->\n.*?<!-- /full -->\n', '', s, flags=re.S)
s = re.sub(r'<!-- directory\n(.*?)-->\n', r'\1', s, flags=re.S)
assert '<!--' not in s and 'hook script' not in s, 'README markers left over'
open(r, 'w', encoding='utf-8').write(s)
PY
if [ "${1:-}" = "--check" ]; then
  diff -r "$out/xcortex" directory/xcortex >/dev/null 2>&1 || {
    echo "claude-plugin/directory/xcortex is out of date with plugins/xcortex — run claude-plugin/build-directory.sh" >&2; exit 1; }
  echo "directory/xcortex is current"
else
  rm -rf directory/xcortex && mkdir -p directory && cp -a "$out/xcortex" directory/xcortex
  echo "built directory/xcortex"
fi
