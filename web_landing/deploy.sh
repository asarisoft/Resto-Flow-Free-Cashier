#!/usr/bin/env bash
# Deploy kasirceria.asdev.id ke Cloudflare Pages. Pakai: ./deploy.sh
set -euo pipefail
cd "$(dirname "$0")"

export CLOUDFLARE_ACCOUNT_ID=b7ed322d213d2052a23eefcd1d31761c
PROJECT=kasirceria
OUT=$(mktemp -d)
trap 'rm -rf "$OUT"' EXIT

rsync -a --exclude .DS_Store --exclude deploy.sh ./ "$OUT"/

VER="web $(date +%Y.%m.%d-%H%M) · $(git rev-parse --short HEAD)"
sed -i '' "s/web dev/$VER/" "$OUT/index.html"
echo "Versi: $VER"

npx -y wrangler pages deploy "$OUT" --project-name="$PROJECT" --branch=main \
  --commit-hash="$(git rev-parse HEAD)" --commit-message="$(git log -1 --pretty=%s)"
