const routeService = require("../services/routeService");

async function getRoute(req, res) {
  try {
    const { busNumber } = req.params;

    const route = await routeService.getRoute(busNumber);

    res.status(200).json(route);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: "Failed to fetch route",
    });
  }
}

module.exports = {
  getRoute,
};