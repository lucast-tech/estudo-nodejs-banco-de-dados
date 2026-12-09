// Back-end (API) do Sistema de Alunos: Node.js + Express + SQLite
// Uso: npm start   e abra http://localhost:3000

const express = require('express');
const path = require('path');
const sqlite3 = require('sqlite3');

const app = express();
const PORTA = 3000;

// Configurações
app.use(express.json());                                   // lê o corpo das requisições em JSON
app.use(express.static(path.join(__dirname, 'public')));  // entrega o index.html e outros arquivos

// Conectar ao SQLite (o arquivo escola.db é criado sozinho se não existir)
const db = new sqlite3.Database(path.join(__dirname, 'escola.db'));

// Criar a tabela automaticamente
db.run(`
    CREATE TABLE IF NOT EXISTS alunos (
        id    INTEGER PRIMARY KEY AUTOINCREMENT,
        nome  TEXT    NOT NULL,
        idade INTEGER NOT NULL,
        email TEXT    NOT NULL
    )
`);

// GET = a API envia alguma coisa: a lista de alunos
app.get('/alunos', (req, res) => {
    db.all('SELECT * FROM alunos ORDER BY id', (err, alunos) => {
        if (err) return res.status(500).json({ erro: err.message });
        res.json(alunos);
    });
});

// POST = a API recebe alguma coisa: um aluno novo
app.post('/alunos', (req, res) => {
    const { nome, idade, email } = req.body;

    if (!nome || !idade || !email) {
        return res.status(400).json({ erro: 'Preencha nome, idade e e-mail.' });
    }

    // Os "?" protegem contra SQL injection: os valores nunca entram colados no texto do SQL
    db.run(
        'INSERT INTO alunos (nome, idade, email) VALUES (?, ?, ?)',
        [nome, Number(idade), email],
        function (err) {
            if (err) return res.status(500).json({ erro: err.message });
            res.status(201).json({ id: this.lastID, nome, idade: Number(idade), email });
        }
    );
});

app.listen(PORTA, () => console.log(`API rodando em http://localhost:${PORTA}`));
