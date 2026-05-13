import Fastify from 'fastify'
import { Pool } from 'pg'

const sql = new Pool({
    user: "postgres",
    password: "senai",
    host: "localhost",
    database: "Join",
    port: 5432
})

servidor.get('/compras', async (request, reply) => {
    const resultado = await sql.query('SELECT * FROM PEDIDO')
    return resultado.rows
})