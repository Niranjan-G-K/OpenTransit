const pool = require("../config/db");

async function addFavorite(userId, busId) {
  const result = await pool.query(
    `
    INSERT INTO favorites (user_id, bus_id)
    VALUES ($1, $2)
    ON CONFLICT (user_id, bus_id)
    DO NOTHING
    RETURNING *;
    `,
    [userId, busId]
  );

  return result.rows[0];
}

async function getFavorites(userId) {
  const result = await pool.query(
    `
    SELECT
      b.bus_id,
      b.bus_number,
      b.destination
    FROM favorites f
    JOIN buses b
      ON f.bus_id = b.bus_id
    WHERE f.user_id = $1
    ORDER BY f.created_at DESC;
    `,
    [userId]
  );

  return result.rows;
}

async function removeFavorite(userId, busId) {
  const query = `
    DELETE FROM favorites
    WHERE user_id = $1
      AND bus_id = $2
    RETURNING *;
  `;

  const result = await pool.query(query, [userId, busId]);

  return result.rows[0];
}

module.exports = {
  addFavorite,
  getFavorites,
};

module.exports = {
  addFavorite,
  getFavorites,
  removeFavorite,
};