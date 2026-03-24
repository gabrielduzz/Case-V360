# Diretrizes de UI/UX e Front-end (Identidade V360)
**Identidade Visual da Marca (v360.io):**
- Laranja (Primária/Destaque): `#FF5C13`
- Roxo Escuro (Fundo Primário/Header): `#391B54`
- Roxo Claro (Secundária/Hover): `#783DBC`
- Amarelo (Avisos/Acentos): `#DDD639`
- Branco (Fundos de card/Texto claro): `#FFFFFF`

**Regras de Front-end (Tailwind + Hotwire/Turbo):**
1. **Estilização Profissional:** Use valores arbitrários do Tailwind para aplicar as cores da marca (ex: `bg-[#391B54]`, `text-[#FF5C13]`, `border-[#783DBC]`). Crie cards limpos com `rounded-xl` e `shadow-md`.
2. **Reatividade (SPA) com Turbo:** A aplicação NÃO DEVE recarregar a página ao interagir com as tarefas (Items).
   - Use `<turbo-frame>` para isolar a criação e edição de listas/itens.
   - Use respostas de **Turbo Stream** nos controllers para adicionar (`append`/`prepend`), atualizar (`replace`) ou remover (`remove`) elementos do DOM instantaneamente.