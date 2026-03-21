# Decisões de Arquitetura e Trade-offs (O que eles pediram)

**Stack Escolhida:** Ruby on Rails, PostgreSQL. *(Podes já documentar que escolheste PostgreSQL porque é robusto, seguro e o padrão de mercado para produção, ao contrário do SQLite).* 

## Segurança (O foco da vaga)

Documenta que a segurança foi pensada desde a conceção (*Security by Design*). Menciona que vais utilizar ferramentas de análise estática como o **Brakeman** para evitar vulnerabilidades (Injeção de SQL, XSS, etc.) e o **Pundit** para garantir que um utilizador não aceda às tarefas de outro.

## Modelagem da Base de Dados

Descreve brevemente as tuas tabelas. Exemplo: "Teremos a tabela `Users` (gerida pelo Devise), `Lists` (pertence a um User) e `Items` (pertencem a uma List)."

## Estratégia de Utilização de IA (Codex)

A Inteligência Artificial foi utilizada como um *Pair Programmer* (*Piloto/Co-piloto*) seguindo os princípios de *Extreme Programming*. A IA não foi utilizada para gerar a aplicação inteira com um único prompt, mas sim de forma iterativa para:

1. Gerar o boilerplate inicial dos testes TDD (`RSpec`).
2. Fazer code review focado em segurança a cada Pull Request.
3. Auxiliar na refatoração de métodos complexos.
