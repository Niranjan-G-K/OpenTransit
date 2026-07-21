const userRepository = require("../repositories/userRepository");

async function getUserById(userId) {
  return await userRepository.getUserById(userId);
}

module.exports = {
  getUserById,
};