#!/bin/bash
# SessionStart hook - kontekst projektu Elixir/Ash przy starcie sesji

cd "$CLAUDE_PROJECT_DIR" || exit 0

echo "## Git status:"
git status --short 2>/dev/null || echo "Brak repozytorium git"

echo ""
echo "## Ostatnie commity:"
git log --oneline -5 2>/dev/null || echo "Brak commitów"

echo ""
echo "## Ash Resources:"
find lib -name "*.ex" -exec grep -l "use Ash.Resource" {} \; 2>/dev/null | sed 's|lib/||' | sort

echo ""
echo "## Docker:"
if docker compose ps --format "table {{.Name}}\t{{.Status}}" 2>/dev/null | grep -q "running"; then
  docker compose ps --format "table {{.Name}}\t{{.Status}}" 2>/dev/null
else
  echo "Kontenery nie uruchomione (docker compose up -d)"
fi

exit 0
