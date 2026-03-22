# Diretrizes de Segurança (Foco da Vaga)
1. **Security by Design:** Antecipe vulnerabilidades como Injeção de SQL, XSS, CSRF e IDOR.
2. **Isolamento de Dados:** Garanta sempre que um usuário (`current_user`) só possa acessar, editar ou deletar recursos (Listas, Itens) que pertençam a ele.
3. **Testes de Segurança:** Inclua nos testes RSpec cenários de falha (ex: testar se a aplicação bloqueia um usuário tentando acessar a URL da lista de outro usuário).