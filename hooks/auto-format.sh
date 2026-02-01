#!/bin/bash
# PostToolUse hook - auto format po edycji pliku Elixir

INPUT=$(cat)
TOOL_RESULT=$(echo "$INPUT" | jq -r '.tool_result // empty')
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Sprawdź czy operacja się powiodła
if [[ "$TOOL_RESULT" == *"error"* ]] || [[ -z "$FILE_PATH" ]]; then
  exit 0
fi

# Formatuj tylko pliki Elixir
if [[ "$FILE_PATH" == *.ex ]] || [[ "$FILE_PATH" == *.exs ]]; then
  if mix format "$FILE_PATH" 2>/dev/null; then
    echo '{"feedback":"Sformatowano: '"$FILE_PATH"'"}'
  fi
fi

exit 0
