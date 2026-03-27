#!/bin/sh
set -e

echo "🚀 Starting Listmonk on Render..."

# Parse DATABASE_URL if provided by Render
if [ -n "$DATABASE_URL" ]; then
    echo "📦 Parsing DATABASE_URL from Render..."
    
    # Extract database connection details from DATABASE_URL
    # Format: postgres://user:password@host:port/database
    DB_USER=$(echo $DATABASE_URL | sed -n 's/.*:\/\/\([^:]*\):.*/\1/p')
    DB_PASS=$(echo $DATABASE_URL | sed -n 's/.*:\/\/[^:]*:\([^@]*\)@.*/\1/p')
    DB_HOST=$(echo $DATABASE_URL | sed -n 's/.*@\([^:]*\):.*/\1/p')
    DB_PORT=$(echo $DATABASE_URL | sed -n 's/.*:\([0-9]*\)\/.*/\1/p')
    DB_NAME=$(echo $DATABASE_URL | sed -n 's/.*\/\([^?]*\).*/\1/p')
    
    echo "✅ Database configuration:"
    echo "   Host: $DB_HOST"
    echo "   Port: $DB_PORT"
    echo "   Database: $DB_NAME"
    echo "   User: $DB_USER"
    
    # Export as environment variables for Listmonk
    export LISTMONK_db__host="$DB_HOST"
    export LISTMONK_db__port="$DB_PORT"
    export LISTMONK_db__user="$DB_USER"
    export LISTMONK_db__password="$DB_PASS"
    export LISTMONK_db__database="$DB_NAME"
    export LISTMONK_db__ssl_mode="require"
fi

# Check if this is first run
if [ "$FIRST_DEPLOY" = "true" ] || [ ! -f /listmonk/.initialized ]; then
    echo "🔧 First deployment detected, running install..."
    ./listmonk --install --yes --config /listmonk/config.toml || true
    touch /listmonk/.initialized
fi

echo "✅ Starting Listmonk application..."
exec ./listmonk --config /listmonk/config.toml