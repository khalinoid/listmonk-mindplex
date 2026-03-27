#!/bin/sh
set -e

echo "🚀 Starting Listmonk on Render..."

# Prefer direct DATABASE_URL (Render provides it)
if [ -n "$DATABASE_URL" ]; then
    echo "📦 Using DATABASE_URL directly"
    
    export LISTMONK_db__database_url="$DATABASE_URL"
    export LISTMONK_db__ssl_mode="require"
else
    echo "❌ DATABASE_URL not found!"
    exit 1
fi

# First deploy install
if [ "$FIRST_DEPLOY" = "true" ] || [ ! -f /listmonk/.initialized ]; then
    echo "🔧 First deployment detected, running install..."
    ./listmonk --install --yes --config /listmonk/config.toml || true
    touch /listmonk/.initialized
fi

echo "✅ Starting Listmonk application..."
exec ./listmonk --config /listmonk/config.toml