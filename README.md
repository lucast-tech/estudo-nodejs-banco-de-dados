# Estudo de Banco de Dados e Node.js

**Aluno:** Lucas Torres Costa

Trabalhos das aulas de Banco de Dados: as tabelas em SQL, as consultas com `INNER JOIN`, e uma API em Node.js com Express e SQLite (o "Sistema de Alunos").

Material da aula: quadro "Banco do dados" no Miro.

## Sumário

- [Tecnologias](#tecnologias)
- [O que aprendi](#o-que-aprendi)
- [Estrutura do projeto](#estrutura-do-projeto)
- [As tabelas do exercício](#as-tabelas-do-exercício)
- [Como rodar](#como-rodar)
- [Rotas da API](#rotas-da-api)
- [Diferenças do código da aula](#diferenças-do-código-da-aula)

## Tecnologias

- **Node.js** (testado na versão 22)
- **Express 5**: cria o servidor e as rotas da API
- **SQLite** (pacote `sqlite3`): banco de dados guardado num arquivo `.db`
- **SQL**: criação das tabelas e consultas
- **HTML, CSS e JavaScript**: a página do Sistema de Alunos
- **DB Browser for SQLite**: programa para abrir e ver o banco

## O que aprendi

- **Onde fica o banco de dados:** dentro dos servidores, que ficam em racks dentro de datacenters. Quando você abre um site, o navegador manda uma *request* para o servidor e recebe uma *response*.
- **Front-end e back-end:** o front-end é a página que a pessoa vê; o back-end (a API) recebe os pedidos e fala com o banco de dados.
- **Tipos de dados:** texto (`varchar`, `text`), números (`integer` para inteiros, `float` para decimais), booleano (`true`/`false`, guardado como `1`/`0`) e datas (`date`). Cuidado: `'10.5'` entre aspas é texto, não número.
- **SQL:** `CREATE TABLE` cria a tabela, `INSERT` coloca linhas, `SELECT ... WHERE` busca, e `INNER JOIN` junta duas tabelas por uma coluna em comum.
- **API:** `GET` é quando a API envia alguma coisa; `POST` é quando a API recebe alguma coisa.

## Estrutura do projeto

```
estudo-nodejs-banco-de-dados/
├── sql/
│   ├── tabelas.sql      # exercício: tabelas usuarios e compras, 5 linhas cada
│   └── consultas.sql    # SELECT, WHERE e INNER JOIN
├── public/
│   └── index.html       # página para cadastrar e listar alunos
├── criar-banco.js       # cria "Lucas Torres Costa.db" e mostra o INNER JOIN
├── index.js             # back-end (API) do Sistema de Alunos
├── package.json         # nome do projeto, dependências e comandos npm
└── package-lock.json    # versões exatas das dependências
```

## As tabelas do exercício

O exercício pedia duas tabelas com 5 linhas cada, ligadas de forma que o `INNER JOIN` pelo código do usuário junte os dados. As duas estão em `sql/tabelas.sql`.

**usuarios**

| Coluna | Tipo | Para que serve |
|---|---|---|
| `id` | INTEGER | Número da linha, criado sozinho (`PRIMARY KEY AUTOINCREMENT`) |
| `cod_usuario` | TEXT | Código do usuário (`U001`...); é a coluna que liga com **compras** |
| `usuario`, `senha` | TEXT | Login (dados inventados) |
| `nome`, `sobrenome`, `email` | TEXT | Dados da pessoa |
| `idade` | INTEGER | Idade |
| `pcd` | BOOLEAN | Pessoa com deficiência (`1` = sim, `0` = não) |
| `data_conta` | DATE | Data em que a conta foi criada |

**compras**

| Coluna | Tipo | Para que serve |
|---|---|---|
| `id` | INTEGER | Número da linha, criado sozinho |
| `produto` | TEXT | Nome do produto |
| `data_compra` | DATE | Data da compra |
| `valor` | REAL | Preço (número com casas decimais) |
| `quantidade` | INTEGER | Quantas unidades |
| `codigo` | TEXT | Código do produto (`X001`...) |
| `cod_usuario` | TEXT | Quem comprou; aponta para `usuarios.cod_usuario` |
| `pago` | BOOLEAN | Se a compra foi paga |

O `INNER JOIN`:

```sql
SELECT A.nome, B.data_compra, B.produto, B.valor, B.quantidade
FROM usuarios A
INNER JOIN compras B ON A.cod_usuario = B.cod_usuario
ORDER BY B.data_compra;
```

Resultado (é o que o `npm run banco` mostra):

| nome | data_compra | produto | valor | quantidade |
|---|---|---|---|---|
| Ana | 2026-12-02 | Tomada | 5 | 3 |
| Bruno | 2026-12-03 | Fio | 20 | 2 |
| Carla | 2026-12-03 | Cano | 15 | 4 |
| Diego | 2026-12-04 | Tomada | 5 | 1 |
| Elisa | 2026-12-05 | Fio | 20 | 5 |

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

Exemplo pelo terminal, com a API rodando:

```bash
# cadastrar um aluno
curl -X POST http://localhost:3000/alunos \
  -H "Content-Type: application/json" \
  -d '{"nome": "Maria", "idade": 21, "email": "maria@exemplo.com"}'
# resposta: {"id":1,"nome":"Maria","idade":21,"email":"maria@exemplo.com"}

# listar os alunos
curl http://localhost:3000/alunos
# resposta: [{"id":1,"nome":"Maria","idade":21,"email":"maria@exemplo.com"}]
```

Se faltar nome, idade ou e-mail, a API responde com erro `400` e a mensagem `Preencha nome, idade e e-mail.`

Os alunos ficam salvos no arquivo `escola.db`, que é criado sozinho na primeira vez que a API roda.

## Diferenças do código da aula

- Na aula os dados iam na URL (por exemplo `/alunos/:nome/:idade/:email`, e `/validar/:usuario/:senha` para login). Aqui eles vão no **corpo da requisição em JSON**, porque o que está na URL fica salvo no histórico do navegador e nos logs do servidor. Por isso uma senha nunca deve ir na URL.
- As consultas usam `?` no lugar dos valores, o que protege contra *SQL injection*.
- A página usa `fetch`, que já vem no navegador, em vez de jQuery.
- A `node_modules` e os arquivos `.db` não vão para o GitHub (estão no `.gitignore`): quem baixar o projeto roda `npm install`.
- As senhas em `sql/tabelas.sql` são inventadas e estão em texto puro só para o exercício. Num sistema de verdade a senha é guardada como *hash*, nunca como texto.
