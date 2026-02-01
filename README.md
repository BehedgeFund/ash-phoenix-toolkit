# Ash Phoenix Toolkit

Plugin Claude Code dla projektów **Elixir/Phoenix** z **Ash Framework**.

## Zawartość

### Skills (2)
| Skill | Opis |
|-------|------|
| `/ash-resource` | Tworzenie i edycja Ash Resources |
| `/liveview-component` | Tworzenie komponentów LiveView z Ash |

### Commands (3)
| Command | Opis |
|---------|------|
| `/check` | Kompilacja + testy (opcjonalnie filtrowane) |
| `/doc-generate` | Generowanie dokumentacji modułu |
| `/test-generate` | Generowanie testów ExUnit |

### Agents (1)
| Agent | Opis |
|-------|------|
| `test-writer` | Autonomiczny agent do pisania testów (równoległe zadania) |

### Hooks (3)
| Hook | Typ | Opis |
|------|-----|------|
| `auto-format.sh` | PostToolUse | Auto `mix format` po edycji .ex/.exs |
| `protect-migrations.sh` | PreToolUse | Blokuje edycję istniejących migracji |
| `session-context.sh` | SessionStart | Pokazuje git status, Ash resources, Docker |

## Instalacja

### Lokalna (w projekcie)
```bash
# Skopiuj folder do .claude/
cp -r plugins/ash-phoenix-toolkit ~/.claude/plugins/
```

### Z GitHub (po opublikowaniu)
```bash
claude plugins add github:BehedgeFund/ash-phoenix-toolkit
```

## Użycie

Po instalacji:
- `/ash-resource Driver` — tworzy nowy Ash Resource
- `/liveview-component users` — tworzy LiveView dla users
- `/check` — kompiluje i uruchamia testy
- `/test-generate Company` — generuje testy dla modułu

## Wymagania

- Elixir 1.14+
- Phoenix 1.7+
- Ash Framework 3.x
- PostgreSQL (dla AshPostgres)

## Licencja

MIT
