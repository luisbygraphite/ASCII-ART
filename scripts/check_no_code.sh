#!/bin/sh
# Fails if any tracked/staged file could leak source: code, video, data, tooling.
bad=$(git ls-files --cached --others --exclude-standard | grep -Ei '\.(py|pyc|npz|mp4|mov|webm|json|log|sh|ipynb|js|ts)$|(^|/)(graphite|tests|\.claude|\.github|pieces)(/|$)' | grep -v '^scripts/check_no_code.sh$')
if [ -n "$bad" ]; then echo "BLOCKED: code/video/tooling files found:"; echo "$bad"; exit 1; fi
big=$(git ls-files --cached --others --exclude-standard | while read f; do [ -f "$f" ] && [ "$(wc -c <"$f")" -gt 52428800 ] && echo "$f"; done)
if [ -n "$big" ]; then echo "BLOCKED: file over 50MB:"; echo "$big"; exit 1; fi
echo "OK: images and docs only"
