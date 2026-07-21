const favoriteRepository = require("../repositories/favoriteRepository");

async function addFavorite(userId, busId) {
  return await favoriteRepository.addFavorite(userId, busId);
}

async function getFavorites(userId) {
  return await favoriteRepository.getFavorites(userId);
}

async function removeFavorite(userId, busId) {
  return await favoriteRepository.removeFavorite(
    userId,
    busId,
  );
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