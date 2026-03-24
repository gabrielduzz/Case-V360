# Case V360 | To-Do List

Uma aplicação de To-Do List moderna, reativa e segura, construída com Ruby on Rails 8, com foco em experiência fluida, isolamento de dados entre usuários e disciplina de engenharia baseada em TDD. O projeto foi estruturado para refletir um cenário real de produto SaaS, com atenção especial a segurança, qualidade de código e entregas incrementais.

## Visão Geral

Esta aplicação permite que usuários autenticados gerenciem listas de tarefas de forma simples e produtiva. Cada usuário possui seu próprio espaço de dados, podendo criar listas, cadastrar tarefas, categorizar itens, alternar status de conclusão em tempo real e exportar conteúdos para CSV.

Além da funcionalidade, o projeto foi pensado para demonstrar maturidade técnica em pontos essenciais para a V360:

- desenvolvimento incremental com Extreme Programming
- preocupação explícita com segurança e compliance
- interface alinhada à identidade visual da marca
- uso prático de IA como apoio ao ciclo de desenvolvimento

## Stack Tecnológica

- Ruby 3.3.6
- Ruby on Rails 8
- PostgreSQL
- Tailwind CSS
- Hotwire
  - Turbo
- RSpec
- Devise

## Arquitetura e Decisões de Engenharia

### Extreme Programming e TDD

O desenvolvimento seguiu uma abordagem orientada por **Extreme Programming (XP)**, com foco em:

- **TDD (Test-Driven Development)**: primeiro os testes, depois a implementação mínima
- **Small Releases**: evolução em ciclos curtos, seguros e validáveis
- **Feedback rápido**: cada funcionalidade foi construída com validação contínua por meio da suíte de testes

Essa abordagem aumentou a previsibilidade das entregas e reduziu o risco de regressões.

### AI-Assisted Coding

O projeto também adotou **desenvolvimento guiado por IA**, com uso assistido para:

- acelerar ciclos Red-Green-Refactor
- sugerir estruturas de testes e implementação mínima
- manter consistência com regras arquiteturais e de segurança
- apoiar decisões de UI/UX com base em diretrizes definidas para o projeto

A IA foi utilizada como suporte de produtividade e revisão, sem abrir mão de validação técnica, critérios de segurança e rastreabilidade das decisões.

### Identidade Visual V360

A interface foi construída com base na identidade visual da V360, priorizando:

- roxo principal como base institucional
- laranja como cor de ação e destaque
- experiência visual limpa, moderna e objetiva
- componentes com boa legibilidade, contraste e hierarquia visual

## Segurança

A segurança foi tratada como requisito funcional do produto, não como refinamento posterior.

### Mentalidade aplicada

O projeto foi desenvolvido com foco em **Security by Design**, considerando riscos comuns do **OWASP Top 10** desde o início da implementação.

### Prevenção de IDOR

O principal destaque está na prevenção de **IDOR (Insecure Direct Object Reference)**, risco crítico em aplicações multiusuário.

Em vez de acessar recursos diretamente por escopos globais como:

```ruby
List.find(params[:id])
```

os controllers utilizam escopo baseado no usuário autenticado:

```ruby
current_user.lists.find(params[:id])
```

e, nas rotas aninhadas:

```ruby
current_user.lists.find(params[:list_id])
```

Esse padrão garante que um usuário não consiga acessar, editar, excluir ou exportar dados pertencentes a outro usuário, mesmo tentando manipular URLs manualmente.

### Isolamento de dados

Esse isolamento foi aplicado nos fluxos de:

- listagem de listas
- edição de listas
- atualização de listas
- exclusão de listas
- criação de itens em listas
- atualização de itens
- exclusão de itens
- exportação CSV

Na prática, isso reforça uma postura compatível com ambientes que exigem maior rigor de privacidade, segregação de dados e compliance entre clientes.

### Outros pontos relevantes

- autenticação com Devise
- uso de Strong Parameters
- proteção CSRF nativa do Rails
- renderização controlada por escopo autenticado
- testes cobrindo cenários felizes e cenários de falha de autorização

## Funcionalidades Implementadas

### Autenticação de Usuários

- cadastro com Devise
- login e logout
- feedback visual para fluxos válidos e inválidos

### Gestão de Listas

- criação de listas
- edição de listas
- exclusão de listas
- dashboard com visual moderno e responsivo

### Gestão de Tarefas

- criação de tarefas dentro de listas
- alternância de status concluída/pendente
- exclusão de tarefas
- categorização de itens

### Reatividade com Hotwire

A aplicação oferece comportamento próximo de SPA em fluxos centrais, sem recarregar a página:

- criação de tarefas com Turbo Stream
- atualização visual imediata dos itens
- remoção de tarefas em tempo real
- alternância de status sem refresh completo

### Categorias

Cada tarefa pode receber uma categoria, exibida visualmente como badge, melhorando a organização e leitura da lista.

### Exportação para CSV

As tarefas de uma lista podem ser exportadas nativamente em CSV, facilitando:

- portabilidade de dados
- auditoria operacional
- integração manual com ferramentas externas

## Qualidade e Testes

A suíte de testes foi construída com RSpec e cobre partes críticas do domínio e da segurança da aplicação.

### Cobertura de comportamento

- autenticação
- validações de modelos
- associações
- requests de controllers
- isolamento entre usuários
- fluxos de criação e atualização
- exportação CSV

### Cobertura de segurança

Especial atenção foi dada aos testes de acesso indevido, validando que a aplicação bloqueia tentativas de manipulação de recursos de outros usuários.

## Como Executar o Projeto

### Pré-requisitos

- Ruby 3.3.x
- Bundler
- Banco configurado localmente
- dependências instaladas

### Subir a aplicação em desenvolvimento

```bash
./bin/dev
```

Esse comando inicia o servidor Rails junto ao watcher do Tailwind, garantindo recompilação automática dos estilos durante o desenvolvimento.

## Como Rodar os Testes

### Executar toda a suíte RSpec

```bash
bundle exec rspec
```

### Executar um arquivo específico

```bash
bundle exec rspec spec/requests/lists_spec.rb
```

## Diferenciais do Projeto

- arquitetura orientada a testes desde o início
- segurança tratada como parte central da solução
- prevenção explícita de IDOR com escopo por `current_user`
- experiência reativa com Hotwire
- UI alinhada à identidade visual da V360
- documentação e estrutura pensadas para avaliação técnica profissional

## Considerações Finais

Este projeto foi concebido não apenas como uma lista de tarefas, mas como uma demonstração prática de engenharia de software aplicada a produto: evolução incremental, foco em segurança, boa experiência de uso e qualidade sustentada por testes.

A proposta é refletir como uma aplicação aparentemente simples pode ser construída com fundamentos sólidos, visão de negócio e responsabilidade técnica.
```

[![Class Diagram](https://img.plantuml.biz/plantuml/svg/hLDDYnH13Bqtz7-8SrAX5q7mC2pBBepAeZ2mx7XGP8XTcUvWVJHLQNNOzUJ1to4U_27znqnLBukZNXQzXRoNrCkhv3G9HXcThQjxqfCZ62oohwkU3K7BiRLKL-az-m4ZEh3iIVO3GOZIXxggAs6n12l6Jd44hNhgXGqQQYx8Oil1eoCl0UvVXcOLu2KdWLUFdpnwaCiLOTd3OfCeBW0JZ1h0LLq1F0Gsi0JsGftcZeyxyXHHo9oSPBnfPXOvPAl4995zTvFpRTmFIjqEcDB74Cq1eOsK-snHD6qq57QKWN4mVmC-_oer3r2asZp9dQJEPXrApGDlVoj_zcAk-oUTvqAkw6GDxgRJK6eZ3wAVftIXJrBK13TOKhBcteLW2JsyCRJ3qSeITcWJlPthipF_TQQo5TVNJHEkPjkNiEWnRHtw_QAkIke6BjCUmdNbWn14xdg1i2kMvnUVKzH5OJG11h81LlI14nqLIDTTfGC2Zf8TRN7wCNqFHzbV0xdVdtspZ5oylltKxhRDsUPoVN7--cpwEdrPboSsJcdZz2ro0A-jOGXwFTXIIXWXCx1qB4SLHec7ZvzgM0xt9m00)](https://editor.plantuml.com/uml/hLDDYnH13Bqtz7-8SrAX5q7mC2pBBepAeZ2mx7XGP8XTcUvWVJHLQNNOzUJ1to4U_27znqnLBukZNXQzXRoNrCkhv3G9HXcThQjxqfCZ62oohwkU3K7BiRLKL-az-m4ZEh3iIVO3GOZIXxggAs6n12l6Jd44hNhgXGqQQYx8Oil1eoCl0UvVXcOLu2KdWLUFdpnwaCiLOTd3OfCeBW0JZ1h0LLq1F0Gsi0JsGftcZeyxyXHHo9oSPBnfPXOvPAl4995zTvFpRTmFIjqEcDB74Cq1eOsK-snHD6qq57QKWN4mVmC-_oer3r2asZp9dQJEPXrApGDlVoj_zcAk-oUTvqAkw6GDxgRJK6eZ3wAVftIXJrBK13TOKhBcteLW2JsyCRJ3qSeITcWJlPthipF_TQQo5TVNJHEkPjkNiEWnRHtw_QAkIke6BjCUmdNbWn14xdg1i2kMvnUVKzH5OJG11h81LlI14nqLIDTTfGC2Zf8TRN7wCNqFHzbV0xdVdtspZ5oylltKxhRDsUPoVN7--cpwEdrPboSsJcdZz2ro0A-jOGXwFTXIIXWXCx1qB4SLHec7ZvzgM0xt9m00)

Inspecting 44 files
.......................C...........C........

Offenses:

config/initializers/devise.rb:27:26: C: [Corrected] Style/StringLiterals: Prefer double-quoted strings unless you need single quotes to avoid extra backslashes for escaping.
  config.mailer_sender = 'please-change-me-at-config-initializers-devise@example.com'
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
config/initializers/devise.rb:39:11: C: [Corrected] Style/StringLiterals: Prefer double-quoted strings unless you need single quotes to avoid extra backslashes for escaping.
  require 'devise/orm/active_record'
          ^^^^^^^^^^^^^^^^^^^^^^^^^^
config/initializers/devise.rb:61:34: C: [Corrected] Layout/SpaceInsideArrayLiteralBrackets: Use space inside array brackets.
  config.case_insensitive_keys = [:email]
                                 ^
config/initializers/devise.rb:66:34: C: [Corrected] Layout/SpaceInsideArrayLiteralBrackets: Use space inside array brackets.
  config.strip_whitespace_keys = [:email]
                                 ^
config/initializers/devise.rb:100:33: C: [Corrected] Layout/SpaceInsideArrayLiteralBrackets: Use space inside array brackets.
  config.skip_session_storage = [:http_auth]
                                ^
spec/factories/users.rb:3:1: C: [Corrected] Layout/EmptyLinesAroundBlockBody: Extra empty line detected at block body beginning.
spec/factories/users.rb:3:1: C: [Corrected] Layout/TrailingWhitespace: Trailing whitespace detected.

Brakeman v8.0.4
Scanning /home/gabri/projetos/Case-V360
» Generating report
== Brakeman Report ==

Application Path: /home/gabri/projetos/Case-V360
Rails Version: 8.1.2
Brakeman Version: 8.0.4
Scan Date: 2026-03-24 14:40:25 -0300
Duration: 0.455875454 seconds
Checks Run: BasicAuth, BasicAuthTimingAttack, CSRFTokenForgeryCVE, ContentTag, CookieSerialization, CreateWith, CrossSiteScripting, DefaultRoutes, Deserialize, DetailedExceptions, DigestDoS, DynamicFinders, EOLRails, EOLRuby, EscapeFunction, Evaluation, Execute, FileAccess, FileDisclosure, FilterSkipping, ForgerySetting, HeaderDoS, I18nXSS, JRubyXML, JSONEncoding, JSONEntityEscape, JSONParsing, LinkTo, LinkToHref, MailTo, MassAssignment, MimeTypeDoS, ModelAttrAccessible, ModelAttributes, ModelSerialize, NestedAttributes, NestedAttributesBypass, NumberToCurrency, PageCachingCVE, Pathname, PermitAttributes, QuoteTableName, Ransack, Redirect, RegexDoS, Render, RenderDoS, RenderInline, RenderRCE, ResponseSplitting, RouteDoS, SQL, SQLCVEs, SSLVerify, SafeBufferManipulation, SanitizeConfigCve, SanitizeMethods, SelectTag, SelectVulnerability, Send, SendFile, SessionManipulation, SessionSettings, SimpleFormat, SingleQuotes, SkipBeforeFilter, SprocketsPathTraversal, StripTags, SymbolDoSCVE, TemplateInjection, TranslateBug, UnsafeReflection, UnsafeReflectionMethods, ValidationRegex, VerbConfusion, WeakRSAKey, WithoutProtection, XMLDoS, YAMLParsing