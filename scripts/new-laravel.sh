#!/usr/bin/env bash

set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECTS="$ROOT/projects"

NAME="${1:-}"

if [[ ! "$NAME" =~ ^[a-zA-Z0-9][a-zA-Z0-9._-]*$ ]]; then
    echo "Usage: cloudpc new laravel <project-name>"
    exit 1
fi

TARGET="$PROJECTS/$NAME"

if [[ -e "$TARGET" ]]; then
    echo "Error: Project already exists: $TARGET"
    exit 1
fi

mkdir -p "$PROJECTS"

echo "Creating Laravel project: $NAME"

composer create-project laravel/laravel "$TARGET"

cd "$TARGET"

if [[ ! -d .git ]]; then
    git init
fi

echo
echo "Laravel project created successfully!"
echo
echo "Next steps:"
echo "  cd projects/$NAME"
echo "  cp .env.example .env"
echo "  php artisan key:generate"
echo "  php artisan serve --host=0.0.0.0"
echo
echo "Database hosts:"
echo "  MySQL: mysql"
echo "  PostgreSQL: postgres"
echo "  Redis: redis"
