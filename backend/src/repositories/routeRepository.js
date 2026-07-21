const pool = require("../config/db");

async function getRoute(busNumber) {
  const query = `
    SELECT
      stop_id,
      stop_name,
      stop_order,
      latitude,
      longitude
    FROM bus_stops
    WHERE bus_number = $1
    ORDER BY stop_order;
  `;

  const result = await pool.query(query, [busNumber]);

  return result.rows;
}

module.exports = {
  getRoute,
};