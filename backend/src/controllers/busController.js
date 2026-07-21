const busService = require("../services/busService");

async function getBuses(req, res) {
  try {
    const buses = await busService.getBuses();

    res.json(buses);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Internal Server Error",
    });
  }
}

module.exports = {
  getBuses,
};