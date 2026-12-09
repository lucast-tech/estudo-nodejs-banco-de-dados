// Cria o arquivo "Lucas Torres Costa.db" (com o nome completo, como o exercício pede)
// a partir de sql/tabelas.sql
// e mostra o resultado do INNER JOIN entre usuarios e compras.
// Uso: npm run banco

const fs = require('fs');
const path = require('path');
const sqlite3 = require('sqlite3');

const ARQUIVO = 'Lucas Torres Costa.db';
const db = new sqlite3.Database(path.join(__dirname, ARQUIVO));
const tabelas = fs.readFileSync(path.join(__dirname, 'sql', 'tabelas.sql'), 'utf8');

db.exec(tabelas, (err) => {
    if (err) {
        console.error('Erro ao criar as tabelas:', err.message);
        process.exit(1);
    }

    const sql = `
        SELECT A.nome, B.data_compra, B.produto, B.valor, B.quantidade
        FROM usuarios A
        INNER JOIN compras B ON A.cod_usuario = B.cod_usuario
        ORDER BY B.data_compra`;

    db.all(sql, (err, linhas) => {
        if (err) {
            console.error('Erro no INNER JOIN:', err.message);
            process.exit(1);
        }
        console.log(`Banco "${ARQUIVO}" criado. Resultado do INNER JOIN:`);
        console.table(linhas);
        db.close();
    });
});
