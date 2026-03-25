# Arquitetura e Domínio de Dados

Este documento detalha a modelagem relacional e o fluxo de dados da aplicação V360 To-Do List.

## Diagrama de Classes

O domínio foi desenhado para garantir integridade referencial e facilitar o isolamento por usuário.

```mermaid
classDiagram
    direction TB

    class User {
        +Integer id
        +String email
        +String encrypted_password
        +DateTime created_at
        +DateTime updated_at
        +has_many lists()
        +validate password_complexity()
    }

    class List {
        +Integer id
        +String title
        +Integer user_id
        +DateTime created_at
        +DateTime updated_at
        +belongs_to user()
        +has_many items()
        +to_csv() String
    }

    class Item {
        +Integer id
        +String description
        +String category
        +Boolean completed
        +Integer list_id
        +DateTime created_at
        +DateTime updated_at
        +belongs_to list()
    }

    User "1" *-- "0..*" List : possui
    List "1" *-- "0..*" Item : contem
```

# Estratégia de Banco de Dados
PostgreSQL: Escolhido por sua conformidade ACID e robustez em concorrência.

Cascata Lógica: Deleções de User propagam para List, que propagam para Item (dependent: :destroy), prevenindo dados órfãos.

Índices: Chaves estrangeiras (user_id, list_id) são indexadas para otimizar as queries escopadas de prevenção de IDOR.

