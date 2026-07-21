const favoriteService = require("../services/favoriteService");

async function addFavorite(req, res) {
  try {
    const { userId, busId } = req.params;

    const favorite = await favoriteService.addFavorite(userId, busId);

    res.status(201).json(favorite);
  } catch (error) {
    console.error(error);
    res.status(500).json({
      message: "Failed to add favorite",
    });
  }
}

async function getFavorites(req, res) {
  try {
    const { userId } = req.params;

    const favorites = await favoriteService.getFavorites(userId);

    res.status(200).json(favorites);
  } catch (error) {
    console.error(error);
    res.status(500).json({
      message: "Failed to fetch favorites",
    });
  }
}

async function removeFavorite(req, res) {
  try {
    const { userId, busId } = req.params;

    const favorite =
        await favoriteService.removeFavorite(
      userId,
      busId,
    );

    if (!favorite) {
      return res.status(404).json({
        message: "Favorite not found",
      });
    }

    res.json({
      message: "Favorite removed successfully",
    });
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: "Server Error",
    });
  }
}

module.exports = {
  addFavorite,
  getFavorites,
};

module.exports = {
  addFavorite,
  getFavorites,
  removeFavorite,
};