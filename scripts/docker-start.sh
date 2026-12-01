#!/bin/sh
# Container entrypoint: apply migrations, load idempotent demo data, start the web app.
set -e

if [ -z "$AUTH_SECRET" ]; then
  AUTH_SECRET="$(node -e "console.log(require('node:crypto').randomBytes(32).toString('hex'))")"
  export AUTH_SECRET
fi

npx prisma migrate deploy
node scripts/seed-db.cjs
exec npx next start
