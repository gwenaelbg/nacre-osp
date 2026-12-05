#!/bin/bash
set -euo pipefail

echo "=== Audit statique Nacre OS ==="
ERR=0

echo "[1/3] Vérification syntaxe Bash..."
while IFS= read -r -d '' f; do
    if head -n 1 "$f" | grep -q "bash"; then
        bash -n "$f" || ERR=1
    fi
done < <(find . -type f \( -name "*.sh" -o -name "*.chroot" -o -path "*/usr/local/bin/*" -o -path "*/usr/local/sbin/*" -o -path "*/dispatcher.d/*" \) -print0)

echo "[2/3] Vérification syntaxe Python3..."
while IFS= read -r -d '' f; do
    if head -n 1 "$f" | grep -q "python3"; then
        python3 -m py_compile "$f" || ERR=1
    fi
done < <(find . -type f \( -path "*/usr/local/bin/*" -o -path "*/usr/local/sbin/*" \) -print0)
find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true

echo "[3/3] Vérification fichiers JSON..."
while IFS= read -r -d '' f; do
    python3 -c "import json,sys; json.load(open(sys.argv[1], encoding='utf-8'))" "$f" || ERR=1
done < <(find . -type f -name "*.json" -print0)

if [ "$ERR" -ne 0 ]; then
    echo "ECHEC de l'audit statique !"
    exit 1
fi
echo "OK : Tous les scripts, applications Python et fichiers JSON sont valides."
