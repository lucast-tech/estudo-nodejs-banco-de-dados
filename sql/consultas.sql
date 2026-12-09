-- Consultas da aula. Rode depois de tabelas.sql.

-- Todos os usuários
SELECT * FROM usuarios;

-- Um único registro: o usuário de id = 1
SELECT nome, email FROM usuarios WHERE id = 1;

-- Só as compras que ainda não foram pagas
SELECT * FROM compras WHERE pago = 0;

-- INNER JOIN: junta cada compra com o usuário que comprou,
-- ligando as duas tabelas pela coluna cod_usuario
SELECT *
FROM usuarios A
INNER JOIN compras B ON A.cod_usuario = B.cod_usuario;

-- O mesmo INNER JOIN, mostrando só algumas colunas
SELECT A.nome, B.data_compra, B.produto, B.valor, B.quantidade,
       B.valor * B.quantidade AS total
FROM usuarios A
INNER JOIN compras B ON A.cod_usuario = B.cod_usuario
ORDER BY B.data_compra;
