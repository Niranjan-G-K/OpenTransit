const busRepository = require("../repositories/busRepository");

async function getBuses() {
  return await busRepository.getAllBuses();
}

module.exports = {
  getBuses,
};