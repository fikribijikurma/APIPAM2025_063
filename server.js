require('dotenv').config(); // Load konfigurasi .env
const express = require('express');
const cors = require('cors'); // Load library CORS
const app = express();
const authRoutes = require('./routes/authRoutes');
const recipeRoutes = require('./routes/recipeRoutes');

// Izinkan akses dari mana saja (Penting untuk akses dari HP Android ke Home Server)
app.use(cors());

app.use(express.json());
app.use(express.urlencoded({ extended: true })); // Tambahkan ini agar bisa membaca x-www-form-urlencoded

// Mengarahkan ke rute yang sesuai
app.use('/auth', authRoutes);
app.use('/recipes', recipeRoutes);

// Gunakan port dari .env, jika tidak ada gunakan 3912
const PORT = process.env.PORT || 3912;

// Tambahkan '0.0.0.0' agar server bisa diakses dari IP jaringan, bukan cuma localhost
app.listen(PORT, '0.0.0.0', () => {
    console.log(`Server running on http://0.0.0.0:${PORT}`);
});