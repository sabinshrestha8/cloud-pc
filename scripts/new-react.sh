#!/usr/bin/env bash

set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECTS="$ROOT/projects"

NAME="${1:-}"

if [[ ! "$NAME" =~ ^[a-zA-Z0-9][a-zA-Z0-9._-]*$ ]]; then
    echo "Usage: cloudpc new react <project-name>"
    exit 1
fi

TARGET="$PROJECTS/$NAME"

if [[ -e "$TARGET" ]]; then
    echo "Error: Project already exists: $TARGET"
    exit 1
fi

mkdir -p "$PROJECTS"

echo "Creating React + TypeScript project: $NAME"

pnpm create vite "$TARGET" --template react-ts

cd "$TARGET"

pnpm install

git init

echo
echo "React project created successfully!"
echo
echo "Next steps:"
echo "  cd projects/$NAME"
echo "  pnpm dev -- --host 0.0.0.0"
echo
echo "Vite normally starts on port 5173."
