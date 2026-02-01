---
name: doc-generate
description: Generowanie dokumentacji dla modułu lub całego projektu
allowed-tools: Read, Grep, Glob, Write
---

Wygeneruj dokumentację dla: $ARGUMENTS

1. Przeczytaj kod źródłowy
2. Zidentyfikuj publiczne API, actions, relacje
3. Stwórz/zaktualizuj plik README.md lub @moduledoc
4. Dodaj przykłady użycia
5. Zaktualizuj CLAUDE.md jeśli odkryłeś nowe konwencje
