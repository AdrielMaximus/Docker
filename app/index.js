const express = require('express');
const { Pool } = require('pg');

const app = express();

const pool = new Pool({
  host: 'db',
  user: process.env.POSTGRES_USER,
  password: process.env.POSTGRES_PASSWORD,
  database: process.env.POSTGRES_DB,
});

app.get('/book', async (req, res) => {
  const { title } = req.query;

  const result = await pool.query(
    'SELECT read FROM books WHERE title ILIKE $1',
    [title]
  );

  if (result.rows.length === 0) {
    return res.json({ found: false });
  }

  res.json({
    found: true,
    read: result.rows[0].read,
  });
});

app.listen(3000, () => {
  console.log('API rodando na porta 3000');
});
