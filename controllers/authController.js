const db = require('../config/db');
const bcrypt = require('bcryptjs');

exports.register = async (req, res) => {
    try {
        const { nama, email, password } = req.body;
        const hashed = await bcrypt.hash(password, 10);

        // Tabel 'users' dengan kolom 'username' (bukan 'pengguna' dengan 'nama')
        const query = 'INSERT INTO users (username, email, password) VALUES (?, ?, ?)';
        await db.query(query, [nama, email, hashed]);
        res.status(201).json({ message: "Registrasi Berhasil" });
    } catch (err) {
        // Tangani duplikat email atau error lain
        res.status(500).json({ message: "Email sudah terdaftar atau terjadi kesalahan server" });
    }
};

exports.login = async (req, res) => {
    try {
        const { email, password } = req.body;
        // Tabel 'users' (bukan 'pengguna')
        const [result] = await db.query('SELECT * FROM users WHERE email = ?', [email]);

        if (result.length > 0 && await bcrypt.compare(password, result[0].password)) {
            // Kirim id_pengguna, nama, username, dan email
            res.json({
                id_pengguna: result[0].id,
                nama: result[0].username,
                username: result[0].username,  // Tambahan untuk SessionManager
                email: result[0].email
            });
        } else {
            res.status(401).json({ message: "Email atau password salah" });
        }
    } catch (err) {
        res.status(500).json({ message: "Terjadi kesalahan pada server" });
    }
};