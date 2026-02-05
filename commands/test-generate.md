---
description: Generowanie testów dla istniejącego modułu
allowed-tools: Read, Grep, Glob, Write, Bash(mix test *)
---

Wygeneruj testy ExUnit dla modułu: $ARGUMENTS

1. Przeczytaj kod źródłowy modułu
2. Zidentyfikuj publiczne funkcje i actions
3. Napisz testy: happy path, edge cases, walidacje
4. Uruchom testy i napraw błędy

## Konwencje testów dla DriverHub
- Plik testowy w `test/driver_hub/` odpowiadający strukturze `lib/`
- Używaj `use DriverHub.DataCase` dla testów z bazą danych
- Dla Ash Resources testuj przez `Ash.create/update/read/destroy`
- Grupuj testy przez `describe "action_name"`
- Nazwy testów: opisuj co testujesz, nie jak
