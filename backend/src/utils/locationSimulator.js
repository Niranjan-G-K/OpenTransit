const pool = require("../config/db");
const { getIO } = require("../socket/socketManager");
const { emitLocationUpdated } = require("../socket/socketEvents");

async function simulateBusMovement() {
  try {
    const result = await pool.query(`
      SELECT
        bl.*,
        b.bus_number
      FROM bus_locations bl
      JOIN buses b
        ON bl.bus_id = b.bus_id
      ORDER BY bl.bus_id
    `);

    for (const bus of result.rows) {
      const latitude =
        Number(bus.latitude) + (Math.random() - 0.5) * 0.0003;

      const longitude =
        Number(bus.longitude) + (Math.random() - 0.5) * 0.0003;

      const speed = Math.floor(Math.random() * 35) + 15;
      const heading = Math.floor(Math.random() * 360);

      await pool.query(
        `
        UPDATE bus_locations
        SET latitude = $1,
            longitude = $2,
            speed = $3,
            heading = $4
        WHERE bus_id = $5
        `,
        [
          latitude,
          longitude,
          speed,
          heading,
          bus.bus_id,
        ],
      );

      emitLocationUpdated(getIO(), {
        busId: bus.bus_id,
        busNumber: bus.bus_number,
        latitude,
        longitude,
        speed,
        heading,
      });
    }

    console.log("Live locations updated");
  } catch (err) {
    console.error("Simulator Error:", err.message);
  }
}

function startLocationSimulation() {
  console.log("Bus Location Simulator Started");

  setInterval(simulateBusMovement, 3000);
}

module.exports = {
  startLocationSimulation,
};
