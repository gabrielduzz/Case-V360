# Decisões de Arquitetura e Trade-offs (O que eles pediram)

**Stack Escolhida:** Ruby on Rails, PostgreSQL. 

## Segurança (O foco da vaga)

A segurança foi pensada desde a conceção (*Security by Design*). Uso de ferramentas de análise estática como o **Brakeman** para evitar vulnerabilidades (Injeção de SQL, XSS, etc.) e o **Pundit** para garantir que um utilizador não aceda às tarefas de outro.

## Modelagem da Base de Dados

Teremos a tabela `Users` (gerida pelo Devise), `Lists` (pertence a um User) e `Items` (pertencem a uma List).

## Estratégia de Utilização de IA (Codex)

A Inteligência Artificial foi utilizada como um *Pair Programmer* (*Piloto/Co-piloto*) seguindo os princípios de *Extreme Programming*. A IA não foi utilizada para gerar a aplicação inteira com um único prompt, mas sim de forma iterativa para:

1. Gerar o boilerplate inicial dos testes TDD (`RSpec`).
2. Fazer code review focado em segurança a cada Pull Request.
3. Auxiliar na refatoração de métodos complexos.
