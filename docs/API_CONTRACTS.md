# Contratos de API e Rotas RESTful

A aplicação segue estritamente os princípios REST. Embora as respostas padrão sejam HTML ou Turbo Streams, a estrutura de endpoints obedece aos contratos abaixo. Todas as rotas exigem autenticação prévia (Sessão/Cookie).

## Domínio: Lists

### `GET /lists`
* **Descrição:** Retorna todas as listas pertencentes ao usuário autenticado.
* **Resposta (200 OK):** HTML renderizado com a collection de listas.

### `POST /lists`
* **Descrição:** Cria uma nova lista vinculada ao usuário.
* **Payload (Form Data):** `list[title]` (String, máx 60 caracteres).
* **Resposta (302 Found):** Redireciona para `/lists`.
* **Erro (422 Unprocessable Content):** Título ausente ou inválido.

### `GET /lists/:id.csv`
* **Descrição:** Exporta os itens da lista em formato CSV.
* **Resposta (200 OK):** Arquivo `text/csv`.
* **Segurança:** Retorna `404 Not Found` se o `:id` pertencer a outro usuário.

### `DELETE /lists/:id`
* **Descrição:** Remove a lista e todas as tarefas associadas.
* **Resposta (303 See Other):** Redireciona para `/lists`.

## Domínio: Items

### `POST /lists/:list_id/items`
* **Descrição:** Adiciona uma tarefa a uma lista específica.
* **Payload:** * `item[description]` (String, obrigatório, máx 255 char)
    * `item[category]` (String, opcional, máx 30 char)
* **Resposta (Turbo Stream):** Injeta o novo item via DOM ID no frontend sem reload.

### `PATCH /lists/:list_id/items/:id`
* **Descrição:** Alterna o status da tarefa (`completed`) ou atualiza seus dados.
* **Comportamento:** Se nenhum payload for enviado, inverte o valor booleano de `completed`.
* **Resposta (Turbo Stream):** Substitui o fragmento HTML do item específico atualizando sua badge e estilo.

---