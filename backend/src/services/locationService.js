const locationRepository = require("../repositories/locationRepository");

async function getAllLocations() {
  return await locationRepository.getAllLocations();
}

async function updateLocation(
  busId,
  latitude,
  longitude,
  speed,
  heading,
) {
  return await locationRepository.updateLocation(
    busId,
    latitude,
    longitude,
    speed,
    heading,
  );
}

module.exports = {
  getAllLocations,
  updateLocation,
};