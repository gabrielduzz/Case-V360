# Arquitetura e Domínio de Dados

Este documento detalha a modelagem relacional e o fluxo de dados da aplicação V360 To-Do List.

## Diagrama de Classes

O domínio foi desenhado para garantir integridade referencial e facilitar o isolamento por usuário.

# Estratégia de Banco de Dados
PostgreSQL: Escolhido por sua conformidade ACID e robustez em concorrência.

Cascata Lógica: Deleções de User propagam para List, que propagam para Item (dependent: :destroy), prevenindo dados órfãos.

Índices: Chaves estrangeiras (user_id, list_id) são indexadas para otimizar as queries escopadas de prevenção de IDOR.

