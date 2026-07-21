const routeRepository = require("../repositories/routeRepository");

async function getRoute(busNumber) {
  return await routeRepository.getRoute(busNumber);
}

module.exports = {
  getRoute,
};