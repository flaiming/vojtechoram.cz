#!/usr/bin/env bash
# Nasadí https://vojtechoram.cz z Macu: server si stáhne origin/main z GitHubu a web sestaví.
set -euo pipefail
cd "$(dirname "$0")"

HOST=flaim@oram.cz
DIR=/www/vojtechoram-new

# Server nasazuje to, co je na GitHubu: necommitnuté nebo nepushnuté změny by se tiše vynechaly.
if [ -n "$(git status --porcelain)" ]; then
    echo "Necommitnuté změny, nenasazuji." >&2
    exit 1
fi
git fetch -q origin main
if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
    echo "HEAD se liší od origin/main, nenasazuji. Nejdřív push nebo pull." >&2
    exit 1
fi

ssh "$HOST" bash -s -- "$DIR" "$(git rev-parse HEAD)" <<'REMOTE'
set -euo pipefail
cd "$1"
git pull -q --ff-only
[ "$(git rev-parse HEAD)" = "$2" ] || { echo "Na serveru je $(git rev-parse --short HEAD), čekal jsem ${2:0:7}." >&2; exit 1; }
npm ci --no-audit --no-fund --loglevel=error </dev/null
npm run build </dev/null
REMOTE

curl -fsS -m 10 --retry 5 --retry-delay 2 --retry-all-errors -o /dev/null https://vojtechoram.cz/ || {
    echo "Web https://vojtechoram.cz/ po nasazení neodpovídá." >&2
    exit 1
}
echo "Nasazeno $(git rev-parse --short HEAD): https://vojtechoram.cz/"
