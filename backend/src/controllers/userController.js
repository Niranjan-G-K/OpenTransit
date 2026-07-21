const userService = require("../services/userService");

async function getUser(req, res) {
  try {
    const { userId } = req.params;

    const user = await userService.getUserById(userId);

    if (!user) {
      return res.status(404).json({
        message: "User not found",
      });
    }

    res.json(user);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: "Server Error",
    });
  }
}

module.exports = {
  getUser,
};