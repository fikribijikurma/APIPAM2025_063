const express = require('express');
const router = express.Router();
const recipeController = require('../controllers/recipeController');

// Rute GET /recipes (untuk mengambil semua data)
router.get('/', recipeController.getAllRecipes);

// Rute GET /recipes/search?q=keyword (untuk pencarian)
router.get('/search', recipeController.searchRecipes);

// Rute POST /recipes/add (untuk menambah resep)
router.post('/add', recipeController.addRecipe);

// Rute PUT /recipes/update/:id (untuk mengupdate resep)
router.put('/update/:id', recipeController.updateRecipe);

// Rute DELETE /recipes/delete/:id (untuk menghapus resep)
// Catatan: User aksesnya ke /recipes/delete/18, jadi path-nya /delete/:id
router.delete('/delete/:id', recipeController.deleteRecipe);

module.exports = router;
