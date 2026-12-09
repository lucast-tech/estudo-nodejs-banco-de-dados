-- Exercício da aula de Banco de Dados
-- Aluno: Lucas Torres Costa
-- Duas tabelas, Usuarios e Compras, com 5 linhas cada.
-- Elas se ligam pela coluna cod_usuario, para o INNER JOIN funcionar.
-- Os dados são inventados, só para o exercício.

DROP TABLE IF EXISTS compras;
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    cod_usuario TEXT    NOT NULL UNIQUE,
    usuario     TEXT    NOT NULL UNIQUE,
    senha       TEXT    NOT NULL,   -- só para estudo: num sistema de verdade a senha nunca fica em texto puro
    nome        TEXT    NOT NULL,
    sobrenome   TEXT    NOT NULL,
    email       TEXT    NOT NULL,
    idade       INTEGER,
    pcd         BOOLEAN NOT NULL DEFAULT 0,   -- 1 = verdadeiro, 0 = falso
    data_conta  DATE    NOT NULL
);

CREATE TABLE compras (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    produto     TEXT    NOT NULL,
    data_compra DATE    NOT NULL,
    valor       REAL    NOT NULL,   -- número com casas decimais (float)
    quantidade  INTEGER NOT NULL,
    codigo      TEXT    NOT NULL,   -- código do produto
    cod_usuario TEXT    NOT NULL REFERENCES usuarios (cod_usuario),
    pago        BOOLEAN NOT NULL DEFAULT 0
);

INSERT INTO usuarios (cod_usuario, usuario, senha, nome, sobrenome, email, idade, pcd, data_conta) VALUES
    ('U001', 'ana.souza',     'senha-ficticia-1', 'Ana',     'Souza',    'ana@exemplo.com',     22, 0, '2026-11-10'),
    ('U002', 'bruno.lima',    'senha-ficticia-2', 'Bruno',   'Lima',     'bruno@exemplo.com',   31, 0, '2026-11-12'),
    ('U003', 'carla.mendes',  'senha-ficticia-3', 'Carla',   'Mendes',   'carla@exemplo.com',   27, 1, '2026-11-20'),
    ('U004', 'diego.alves',   'senha-ficticia-4', 'Diego',   'Alves',    'diego@exemplo.com',   45, 0, '2026-12-01'),
    ('U005', 'elisa.martins', 'senha-ficticia-5', 'Elisa',   'Martins',  'elisa@exemplo.com',   19, 0, '2026-12-03');

INSERT INTO compras (produto, data_compra, valor, quantidade, codigo, cod_usuario, pago) VALUES
    ('Tomada', '2026-12-02',  5.00, 3, 'X001', 'U001', 1),
    ('Fio',    '2026-12-03', 20.00, 2, 'X002', 'U002', 1),
    ('Cano',   '2026-12-03', 15.00, 4, 'X003', 'U003', 0),
    ('Tomada', '2026-12-04',  5.00, 1, 'X001', 'U004', 1),
    ('Fio',    '2026-12-05', 20.00, 5, 'X002', 'U005', 0);
