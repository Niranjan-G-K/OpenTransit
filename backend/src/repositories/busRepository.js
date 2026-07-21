const pool = require("../config/db");

async function getAllBuses() {
  // Fetch all buses
  const busResult = await pool.query(
    "SELECT * FROM buses ORDER BY bus_id"
  );

  const buses = busResult.rows;

  // Fetch stops for each bus
  for (const bus of buses) {
    const stopResult = await pool.query(
      `SELECT stop_name
       FROM bus_stops
       WHERE bus_number = $1
       ORDER BY stop_order`,
      [bus.bus_number]
    );

    bus.stops = stopResult.rows.map(
      (stop) => stop.stop_name
    );
  }

  return buses;
}

module.exports = {
  getAllBuses,
};