#!/usr/bin/env bash
set -euo pipefail

XBOARD_DIR="${1:-/root/xboard-one-click/runtime/Xboard}"
DB_FILE="${XBOARD_DIR}/.docker/.data/database.sqlite"

log(){ echo "[xboard-db-repair] $*"; }

cd "$XBOARD_DIR"

if [ -f "$DB_FILE" ]; then
  cp -a "$DB_FILE" "${DB_FILE}.bak.$(date +%Y%m%d-%H%M%S)"
fi

docker compose down

docker compose run --rm -T xboard php artisan xboard:update

python3 - "$DB_FILE" <<'PY'
import sqlite3,sys
p=sys.argv[1]
with sqlite3.connect(p) as c:
    tables={x[0] for x in c.execute("select name from sqlite_master where type='table'")}
for t in ('migrations','v2_plugins'):
    if t not in tables:
        raise SystemExit('missing '+t)
print('database ok')
PY

docker compose up -d
log "修复完成"
