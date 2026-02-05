---
name: check
invocable: true
description: Uruchamia kompilację i testy na żądanie. Opcjonalnie filtruje testy po nazwie.
---

# Sprawdzanie projektu

## Kompilacja
Uruchom kompilację z pełnym sprawdzaniem ostrzeżeń:
```bash
mix compile --all-warnings --warnings-as-errors
```

Jeśli kompilacja się nie powiedzie, napraw błędy przed uruchomieniem testów.

## Testy
Po udanej kompilacji uruchom testy:

- Jeśli użytkownik podał argument (np. `/check company`), uruchom tylko pasujące testy:
  ```bash
  mix test test/**/*{argument}*_test.exs
  ```

- Jeśli brak argumentu, uruchom wszystkie testy:
  ```bash
  mix test
  ```

## W przypadku błędów
- Błędy kompilacji: napraw i uruchom kompilację ponownie
- Błędy testów: napraw kod i uruchom ponownie tylko nieudane testy
- Użyj `--trace` dla szczegółowej diagnostyki timeout'ów

## Podsumowanie
Na końcu podaj krótkie podsumowanie: ile testów przeszło, ile błędów naprawiono.
