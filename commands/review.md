# Code Review — Elixir/Ash/Phoenix

Przeprowadź szczegółowe code review dla zmian w tym projekcie.

## Zakres review

Przeanalizuj zmiany pod kątem poniższych kategorii.

---

## 1. Ash Resources

### Actions
- [ ] Czy actions mają zdefiniowane `accept` z minimalnymi wymaganymi polami?
- [ ] Czy `:update` nie akceptuje pól immutable (np. `tax_id`, `email` jako login)?
- [ ] Czy custom actions mają jasno zdefiniowany cel i nie duplikują domyślnych?
- [ ] Czy używane są `defaults [:read, :destroy]` gdzie to możliwe?

### Attributes
- [ ] Czy `allow_nil?: false` jest ustawione dla wymaganych pól?
- [ ] Czy `public?: true` jest tylko na polach, które powinny być publiczne?
- [ ] Czy używane są odpowiednie typy (`:string`, `:integer`, `:decimal`, etc.)?
- [ ] Czy `uuid_primary_key :id` jest użyte zamiast auto-increment?

### Identities
- [ ] Czy unikalne pola biznesowe mają zdefiniowane `identity`?
- [ ] Czy nazwy identities są opisowe (`unique_email`, `unique_tax_id`)?

### Relationships
- [ ] Czy relacje mają poprawny typ (`belongs_to`, `has_many`, `has_one`)?
- [ ] Czy `destination_attribute` jest poprawnie ustawiony?
- [ ] Czy brakujące relacje nie powodują N+1 queries?

### Validations
- [ ] Czy walidacje są na poziomie Resource (nie tylko DB constraints)?
- [ ] Czy formaty są walidowane (email, NIP, telefon)?
- [ ] Czy custom validations mają jasne komunikaty błędów?

---

## 2. Bezpieczeństwo

### Policies
- [ ] Czy każdy Resource ma zdefiniowane policies?
- [ ] Czy domyślna policy to `forbid` (deny by default)?
- [ ] Czy `:read` nie jest zbyt permissive (`always()` tylko gdy naprawdę publiczne)?
- [ ] Czy mutacje (`:create`, `:update`, `:destroy`) wymagają `actor_present()`?
- [ ] Czy wrażliwe akcje sprawdzają role/uprawnienia aktora?

### Authorization patterns
```elixir
# DOBRZE - explicit deny by default
policies do
  policy action_type(:read) do
    authorize_if actor_present()
  end

  policy action_type(:create) do
    authorize_if actor_attribute_equals(:role, :admin)
  end
end

# ŹLE - zbyt otwarte
policies do
  policy always() do
    authorize_if always()
  end
end
```

### Inne
- [ ] Czy nie ma hardcoded secrets w kodzie?
- [ ] Czy dane wrażliwe nie są logowane?
- [ ] Czy inputy są sanityzowane przed użyciem w queries?

---

## 3. Wydajność

### N+1 Queries
- [ ] Czy relacje są ładowane przez `Ash.Query.load/2` zamiast w pętli?
- [ ] Czy LiveView nie wykonuje queries w render?
- [ ] Czy używane jest `Ash.read!` z `load:` option?

```elixir
# DOBRZE - eager loading
Company
|> Ash.Query.load([:drivers, :orders])
|> Ash.read!()

# ŹLE - N+1
companies = Ash.read!(Company)
Enum.map(companies, fn c -> Ash.load!(c, :drivers) end)
```

### Paginacja
- [ ] Czy listy są paginowane (nie ładujemy 10k rekordów)?
- [ ] Czy używane jest `Ash.Query.limit/2`?

### Indeksy
- [ ] Czy pola używane w filtrach mają indeksy w migracji?
- [ ] Czy foreign keys mają indeksy?

---

## 4. Konwencje Phoenix/LiveView

### LiveView
- [ ] Czy używane są `stream` zamiast `assign` dla list?
- [ ] Czy `handle_event` zwraca `{:noreply, socket}`?
- [ ] Czy formularze używają `AshPhoenix.Form`?
- [ ] Czy komponenty są w osobnych modułach (nie inline)?

### Routing
- [ ] Czy routes używają `live` macro dla LiveView?
- [ ] Czy RESTful naming (`/companies`, `/companies/:id`)?

### Templates
- [ ] Czy używane są komponenty CoreComponents?
- [ ] Czy nie ma logiki biznesowej w templateach?
- [ ] Czy atrybuty są escapowane (brak XSS)?

---

## 5. Testy

### Pokrycie
- [ ] Czy każdy Resource ma testy?
- [ ] Czy testowane są wszystkie actions (create, read, update, destroy)?
- [ ] Czy testowane są edge cases (nil, duplikaty, nieprawidłowe dane)?
- [ ] Czy testowane są policies (z aktorem i bez)?

### Jakość testów
- [ ] Czy testy są izolowane (`async: true` gdzie możliwe)?
- [ ] Czy używane są helpery/factories zamiast duplikacji?
- [ ] Czy assertions są konkretne (nie `assert {:ok, _}`)?

### Wzorzec testu Ash
```elixir
describe "create" do
  test "tworzy z poprawnymi danymi" do
    assert {:ok, record} =
      Resource
      |> Ash.Changeset.for_create(:create, valid_attrs())
      |> Ash.create(actor: actor())

    assert record.field == expected_value
  end

  test "wymaga aktora" do
    assert {:error, %Ash.Error.Forbidden{}} =
      Resource
      |> Ash.Changeset.for_create(:create, valid_attrs())
      |> Ash.create()  # brak aktora
  end
end
```

---

## 6. Kod

### Czytelność
- [ ] Czy moduły mają `@moduledoc`?
- [ ] Czy funkcje publiczne mają `@doc`?
- [ ] Czy nazwy są opisowe i po angielsku?
- [ ] Czy nie ma dead code / zakomentowanego kodu?

### Formatowanie
- [ ] Czy kod przechodzi `mix format`?
- [ ] Czy nie ma warnings przy kompilacji?
- [ ] Czy `mix credo` nie zgłasza poważnych problemów?

---

## Output

Dla każdej znalezionej uwagi podaj:

1. **Plik:linia** — lokalizacja problemu
2. **Kategoria** — (Security/Performance/Convention/Test/Bug)
3. **Severity** — (Critical/Warning/Info)
4. **Problem** — co jest nie tak
5. **Sugestia** — jak naprawić

### Przykład outputu

```
## Wyniki Code Review

### Critical

#### [Security] lib/driver_hub/users/user.ex:45
**Problem:** Policy dla `:update` używa `always()` - każdy może edytować dowolnego usera.
**Sugestia:** Zmień na `authorize_if expr(id == ^actor(:id))` lub sprawdzaj role.

### Warning

#### [Performance] lib/driver_hub_web/live/company_live/index.ex:23
**Problem:** Ładowanie relacji `drivers` w pętli powoduje N+1 queries.
**Sugestia:** Użyj `Ash.Query.load([:drivers])` przed iteracją.

### Info

#### [Convention] lib/driver_hub/orders/order.ex:1
**Problem:** Brak `@moduledoc` w Resource.
**Sugestia:** Dodaj dokumentację opisującą cel Resource.

---

## Podsumowanie

| Kategoria | Critical | Warning | Info |
|-----------|----------|---------|------|
| Security  | 1        | 0       | 0    |
| Performance | 0      | 1       | 0    |
| Convention | 0       | 0       | 1    |
| **Razem** | **1**    | **1**   | **1**|
```

---

## Instrukcje

1. Uruchom `git diff` aby zobaczyć zmiany
2. Przeanalizuj każdy zmieniony plik
3. Sprawdź wszystkie kategorie z checklisty
4. Wygeneruj raport w formacie powyżej
5. Na końcu daj rekomendację: **APPROVE** / **REQUEST CHANGES** / **NEEDS DISCUSSION**
