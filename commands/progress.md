# Progress Tracker

Zarządzanie postępem implementacji MVP DriverHub.

## Użycie

- `/progress` - pokaż aktualny postęp
- `/progress done 1.5` - oznacz task 1.5 jako ukończony
- `/progress next` - pokaż następne zadania
- `/progress phase` - pokaż postęp per faza

## Instrukcje dla AI

1. **Pokaż postęp** - uruchom `bin/progress` i wyświetl wynik
2. **Oznacz jako done** - uruchom `bin/progress done X.Y` gdzie X.Y to numer taska
3. **Następny task** - uruchom `bin/progress next` i zaproponuj rozpoczęcie

## Workflow implementacji

Gdy user chce pracować nad projektem:

1. Uruchom `bin/progress` żeby zobaczyć stan
2. Zaproponuj następny task z listy
3. Po ukończeniu taska:
   - Uruchom testy: `mix test`
   - Sprawdź format: `mix format`
   - Oznacz jako done: `bin/progress done X.Y`
4. Pokaż zaktualizowany postęp

## Argumenty

$ARGUMENTS - opcjonalne: `done X.Y`, `next`, `phase`, lub puste dla statusu

## Akcje

Jeśli argument to:
- **puste lub "status"** → uruchom `bin/progress`
- **"done X.Y"** → uruchom `bin/progress done X.Y`
- **"next"** → uruchom `bin/progress next` i zaproponuj task
- **"phase"** → uruchom `bin/progress phase`
- **numer taska (np. "1.5")** → pokaż szczegóły taska z docs/IMPLEMENTATION_PLAN.md i zapytaj czy zacząć

## Po oznaczeniu taska jako done

1. Pokaż zaktualizowany postęp
2. Zapytaj: "Kontynuujemy z następnym taskiem?"
3. Jeśli tak - pokaż szczegóły następnego i zacznij implementację
