# Estudo de Banco de Dados e Node.js

**Aluno:** Lucas Torres Costa

Trabalhos das aulas de Banco de Dados: as tabelas em SQL, as consultas com `INNER JOIN`, e uma API em Node.js com Express e SQLite (o "Sistema de Alunos").

Material da aula: quadro "Banco do dados" no Miro.

## O que aprendi

- **Onde fica o banco de dados:** dentro dos servidores, que ficam em racks dentro de datacenters. Quando você abre um site, o navegador manda uma *request* para o servidor e recebe uma *response*.
- **Front-end e back-end:** o front-end é a página que a pessoa vê; o back-end (a API) recebe os pedidos e fala com o banco de dados.
- **Tipos de dados:** texto (`varchar`, `text`), números (`integer` para inteiros, `float` para decimais), booleano (`true`/`false`, guardado como `1`/`0`) e datas (`date`). Cuidado: `'10.5'` entre aspas é texto, não número.
- **SQL:** `CREATE TABLE` cria a tabela, `INSERT` coloca linhas, `SELECT ... WHERE` busca, e `INNER JOIN` junta duas tabelas por uma coluna em comum.
- **API:** `GET` é quando a API envia alguma coisa; `POST` é quando a API recebe alguma coisa.

## Arquivos

| Arquivo | O que é |
|---|---|
| `sql/tabelas.sql` | Exercício: tabelas **usuarios** e **compras**, 5 linhas cada, ligadas pela coluna `cod_usuario` |
| `sql/consultas.sql` | `SELECT`, `WHERE` e o `INNER JOIN` entre as duas tabelas |
| `criar-banco.js` | Cria o arquivo `Lucas Torres Costa.db` com as duas tabelas e mostra o resultado do `INNER JOIN` |
| `index.js` | Back-end (API) do Sistema de Alunos, com Express e SQLite |
| `public/index.html` | Página para cadastrar e listar alunos |

## Como rodar

Precisa ter o [Node.js](https://nodejs.org/pt-br/download) instalado.

```bash
npm install        # baixa as dependências (cria a pasta node_modules)
npm run banco      # cria "Lucas Torres Costa.db" e mostra o INNER JOIN de usuarios e compras
npm start          # sobe a API em http://localhost:3000
```

Depois de `npm start`, abra http://localhost:3000 no navegador para usar o Sistema de Alunos.

Também dá para abrir o `Lucas Torres Costa.db` no **DB Browser for SQLite** e rodar o `sql/consultas.sql` na aba *Execute SQL*.

> O arquivo `Lucas Torres Costa.db` gerado aqui é só uma representação do que foi entregue no exercício da aula, não o arquivo entregue em si. Os dados das tabelas são inventados.

## Rotas da API

| Método | Rota | O que faz |
|---|---|---|
| `GET` | `/alunos` | Lista os alunos cadastrados |
| `POST` | `/alunos` | Cadastra um aluno. Corpo em JSON: `{ "nome": "...", "idade": 20, "email": "..." }` |

## Diferenças do código da aula

- Na aula os dados iam na URL (por exemplo `/alunos/:nome/:idade/:email`, e `/validar/:usuario/:senha` para login). Aqui eles vão no **corpo da requisição em JSON**, porque o que está na URL fica salvo no histórico do navegador e nos logs do servidor. Por isso uma senha nunca deve ir na URL.
- As consultas usam `?` no lugar dos valores, o que protege contra *SQL injection*.
- A página usa `fetch`, que já vem no navegador, em vez de jQuery.
- A `node_modules` e os arquivos `.db` não vão para o GitHub (estão no `.gitignore`): quem baixar o projeto roda `npm install`.
- As senhas em `sql/tabelas.sql` são inventadas e estão em texto puro só para o exercício. Num sistema de verdade a senha é guardada como *hash*, nunca como texto.
