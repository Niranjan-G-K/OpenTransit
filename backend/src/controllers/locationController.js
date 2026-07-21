const locationService = require("../services/locationService");
const { getIO } = require("../socket/socketManager");
const { emitLocationUpdated } = require("../socket/socketEvents");

async function getAllLocations(req, res) {
  try {
    const locations = await locationService.getAllLocations();

    res.status(200).json(locations);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Failed to fetch bus locations",
    });
  }
}

async function updateLocation(req, res) {
  try {
    const { busId } = req.params;
    const { latitude, longitude, speed, heading } = req.body;

    const location = await locationService.updateLocation(
      busId,
      latitude,
      longitude,
      speed,
      heading,
    );

    if (!location) {
      return res.status(404).json({
        message: "Bus location not found",
      });
    }

    emitLocationUpdated(getIO(), {
      busId: location.bus_id,
      busNumber: location.bus_number,
      latitude: location.latitude,
      longitude: location.longitude,
      speed: location.speed,
      heading: location.heading,
    });

    res.status(200).json({
      message: "Location updated successfully",
      location,
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Failed to update location",
    });
  }
}

module.exports = {
  getAllLocations,
  updateLocation,
};
