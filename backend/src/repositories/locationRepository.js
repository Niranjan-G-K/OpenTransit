const pool = require("../config/db");

async function getAllLocations() {
  const query = `
    SELECT
      bl.location_id,
      bl.bus_id,
      b.bus_number,
      bl.latitude,
      bl.longitude,
      bl.speed,
      bl.heading,
      bl.updated_at
    FROM bus_locations bl
    JOIN buses b
      ON bl.bus_id = b.bus_id
    ORDER BY bl.bus_id;
  `;

  const result = await pool.query(query);
  return result.rows;
}

async function updateLocation(
  busId,
  latitude,
  longitude,
  speed,
  heading,
) {
  const query = `
    UPDATE bus_locations
    SET
      latitude = $1,
      longitude = $2,
      speed = $3,
      heading = $4,
      updated_at = CURRENT_TIMESTAMP
    WHERE bus_id = $5;

    SELECT
      bl.location_id,
      bl.bus_id,
      b.bus_number,
      bl.latitude,
      bl.longitude,
      bl.speed,
      bl.heading,
      bl.updated_at
    FROM bus_locations bl
    JOIN buses b
      ON bl.bus_id = b.bus_id
    WHERE bl.bus_id = $5;
  `;

  const values = [
    latitude,
    longitude,
    speed,
    heading,
    busId,
  ];

  const result = await pool.query(query, values);

  return result[1].rows[0];
}

module.exports = {
  getAllLocations,
  updateLocation,
};