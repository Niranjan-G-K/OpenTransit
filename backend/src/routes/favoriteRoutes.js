const express = require("express");

const router = express.Router();

const favoriteController = require("../controllers/favoriteController");

// Add a bus to favorites
router.post("/:userId/:busId", favoriteController.addFavorite);

// Get all favorite buses of a user
router.get("/:userId", favoriteController.getFavorites);

router.delete(
  "/:userId/:busId",
  favoriteController.removeFavorite,
);

module.exports = router;