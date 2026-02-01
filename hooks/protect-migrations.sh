#!/bin/bash
# PreToolUse hook - blokada edycji istniejących migracji
# Chroni przed przypadkową modyfikacją migracji już uruchomionych w bazie

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // empty')
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Sprawdź tylko dla narzędzi edytujących pliki
if [[ "$TOOL_NAME" != "Edit" && "$TOOL_NAME" != "Write" ]]; then
  exit 0
fi

# Sprawdź czy ścieżka zawiera folder migracji
if [[ "$FILE_PATH" == *"/priv/repo/migrations/"* ]] || [[ "$FILE_PATH" == "priv/repo/migrations/"* ]]; then
  # Blokuj tylko jeśli plik już istnieje (istniejąca migracja)
  if [ -f "$FILE_PATH" ]; then
    echo '{"decision":"block","reason":"Nie edytuj istniejących migracji! Utwórz nową migrację przez: mix ash.codegen"}'
    exit 0
  fi
fi

exit 0
