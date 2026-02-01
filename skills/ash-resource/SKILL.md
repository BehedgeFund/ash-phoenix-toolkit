---
name: ash-resource
description: >
  Tworzenie i edycja Ash Framework Resources.
  Użyj gdy zadanie dotyczy modeli danych, resources, actions lub policies.
user-invocable: true
---

# Ash Resource - Przewodnik

## Placeholdery

W szablonach używaj:
- `<AppName>` → nazwa aplikacji (np. `MyApp`)
- `<Domain>` → domena Ash (np. `Accounts`, `Products`)
- `<Resource>` → nazwa resource (np. `User`, `Product`)
- `<table_name>` → nazwa tabeli (np. `users`, `products`)

## Generowanie nowego Resource

Zawsze używaj Igniter/Ash generatora:

```bash
mix ash.gen.resource <AppName>.<Domain>.<Resource> --extend postgres
mix ash.gen.domain <AppName>.<Domain>
```

## Szablon Resource

```elixir
defmodule <AppName>.<Domain>.<Resource> do
  use Ash.Resource,
    domain: <AppName>.<Domain>,
    data_layer: AshPostgres.DataLayer,
    authorizers: [Ash.Policy.Authorizer]

  postgres do
    table "<table_name>"
    repo <AppName>.Repo
  end

  attributes do
    uuid_primary_key :id

    # Atrybuty - dostosuj do resource
    attribute :name, :string, allow_nil?: false, public?: true
    attribute :status, :atom, constraints: [one_of: [:active, :inactive]], default: :active, public?: true

    timestamps()
  end

  relationships do
    # belongs_to :parent, <AppName>.<Domain>.Parent
    # has_many :children, <AppName>.<Domain>.Child
  end

  actions do
    defaults [:read, :destroy]

    create :create do
      accept [:name, :status]
    end

    update :update do
      accept [:name, :status]
    end
  end

  policies do
    # Odczyt - dostępny dla wszystkich
    policy action_type(:read) do
      authorize_if always()
    end

    # Modyfikacje - wymagają zalogowanego użytkownika
    policy action_type([:create, :update, :destroy]) do
      authorize_if actor_present()
    end
  end

  identities do
    # Unikalne pola - dostosuj do resource
    # identity :unique_email, [:email]
  end
end
```

## Typowe atrybuty

```elixir
# Tekst
attribute :name, :string, allow_nil?: false, public?: true
attribute :description, :string, public?: true

# Email
attribute :email, :string, allow_nil?: false, public?: true

# Enum/Atom z ograniczeniami
attribute :status, :atom, constraints: [one_of: [:pending, :active, :completed]], public?: true

# Boolean z domyślną wartością
attribute :active, :boolean, default: true, public?: true

# Liczby
attribute :amount, :decimal, public?: true
attribute :quantity, :integer, public?: true

# Data/Czas
attribute :scheduled_at, :utc_datetime, public?: true

# Array
attribute :tags, {:array, :string}, default: [], public?: true

# Timestamps (automatyczne)
timestamps()
```

## Typowe relacje

```elixir
relationships do
  belongs_to :company, <AppName>.Companies.Company
  has_many :orders, <AppName>.Orders.Order
end
```

## Zasady

- Generuj resource przez `mix ash.gen.resource` (Igniter)
- Zawsze definiuj explicit actions (nie używaj `defaults [:create, :update]`)
- `uuid_primary_key` zamiast integer ID
- Każdy resource MUSI mieć sekcję `policies`
- Nazwy tabel w liczbie mnogiej: `users`, `products`, `orders`
- Atrybuty publiczne: `public?: true`

## Generowanie migracji

Po utworzeniu/edycji resource:

```bash
mix ash.codegen --name nazwa_migracji
mix ash.migrate
```
