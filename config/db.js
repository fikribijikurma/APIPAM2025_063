require('dotenv').config();
const mysql = require('mysql2');

// GANTI createConnection JADI createPool
const db = mysql.createPool({
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASS, // Pastikan ini sesuai nama di .env kamu
    database: process.env.DB_NAME,
    waitForConnections: true,
    connectionLimit: 10, // Maksimal 10 koneksi sekaligus
    queueLimit: 0
});

// HAPUS db.connect(...) 
// Pool tidak butuh connect manual, dia otomatis connect pas ada query.

console.log('Database Pool Created (Ready to use)');

// PENTING: Pakai .promise() biar support async/await di Controller baru tadi
module.exports = db.promise();