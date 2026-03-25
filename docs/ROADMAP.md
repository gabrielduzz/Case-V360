# Roadmap de Produto e Engenharia

Este documento consolida o backlog de futuras implementações, categorizadas por impacto no negócio e esforço técnico.

## Fase 1: Evolução da Experiência do Usuário (UX)
* **Ordenação Drag-and-Drop:** Permitir que usuários reordenem tarefas dentro de uma lista arrastando-as. *Requisito Técnico: Integrar Sortable.js com Stimulus controllers e adicionar coluna `position` na tabela `items`.*
* **Filtros Dinâmicos:** Adicionar botões no topo da lista para filtrar visualmente (Ex: "Apenas Pendentes", "Concluídas", "Por Categoria") sem recarregar a página.
* **Paginação:** Implementar paginação via Turbo Frames para listas que excedam 100 itens, preservando a performance do navegador e do banco de dados.

## Fase 2: Integrações e Automações
* **Integração Google Calendar:**  Sincronizar itens que possuam data de entrega (deadline) diretamente com a agenda do Google do usuário.
    * *Arquitetura:* Implementar fluxo OAuth2 para obtenção de *access* e *refresh tokens*. Utilizar processamento em background, com Solid Queue, para não bloquear a requisição web durante a chamada à API do Google.
* **Notificações por E-mail:** Envio de resumos matinais diários utilizando o ActionMailer.

## Fase 3: Segurança e Governança
* **Múltiplos Fatores de Autenticação (2FA):** Adicionar camada TOTP (Time-based One-Time Password) no login para contas com dados sensíveis.
* **Gerenciamento de Sessões:** Painel onde o usuário pode visualizar e revogar acessos de outros dispositivos (ex: "Deslogar de todos os outros computadores").
* **Soft Delete:** Implementar a gem `paranoia` ou `discard` para não excluir registros permanentemente (`DELETE`), mas sim marcá-los como excluídos (`deleted_at`), permitindo recuperação de dados apagados acidentalmente e mantendo integridade de auditoria.