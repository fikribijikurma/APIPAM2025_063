const db = require('../config/db');

// Ambil semua resep (Home)
exports.getAllRecipes = async (req, res) => {
    try {
        const [results] = await db.query('SELECT * FROM recipes ORDER BY id_resep DESC');
        res.json(results);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

// Cari resep berdasarkan nama atau daerah (Search)
exports.searchRecipes = async (req, res) => {
    try {
        const query = req.query.q;
        const [results] = await db.query('SELECT * FROM recipes WHERE nama_resep LIKE ? OR asal_daerah LIKE ?',
            [`%${query}%`, `%${query}%`]);
        res.json(results);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

// Tambah Resep Baru
exports.addRecipe = async (req, res) => {
    try {
        const { nama_resep, asal_daerah, waktu_masak, porsi, bahan, cerita, url_video, url_gambar } = req.body;
        const sql = `INSERT INTO recipes (nama_resep, asal_daerah, waktu_masak, porsi, bahan, cerita, url_video, url_gambar)
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?)`;
        const [result] = await db.query(sql, [nama_resep, asal_daerah, waktu_masak, porsi, bahan, cerita, url_video, url_gambar]);
        res.status(201).json({ message: "Resep berhasil ditambahkan", id: result.insertId });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

// Hapus Resep
exports.deleteRecipe = async (req, res) => {
    try {
        const { id } = req.params;
        const [result] = await db.query('DELETE FROM recipes WHERE id_resep = ?', [id]);

        if (result.affectedRows === 0) {
            return res.status(404).json({ message: "Resep tidak ditemukan" });
        }

        res.json({ message: "Resep berhasil dihapus" });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

// Update Resep (Tambahkan ini di paling bawah file controller)
exports.updateRecipe = async (req, res) => {
    try {
        const { id } = req.params;
        const { nama_resep, asal_daerah, waktu_masak, porsi, bahan, cerita, url_video, url_gambar } = req.body;
        
        const sql = `UPDATE recipes SET 
                     nama_resep = ?, asal_daerah = ?, waktu_masak = ?, 
                     porsi = ?, bahan = ?, cerita = ?, 
                     url_video = ?, url_gambar = ? 
                     WHERE id_resep = ?`;
                     
        const [result] = await db.query(sql, [
            nama_resep, asal_daerah, waktu_masak, 
            porsi, bahan, cerita, 
            url_video, url_gambar, id
        ]);

        if (result.affectedRows === 0) {
            return res.status(404).json({ message: "Resep tidak ditemukan untuk diupdate" });
        }

        res.json({ message: "Resep berhasil diperbarui" });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};