const pool = require("../config/db");

async function getUserById(userId) {
  const result = await pool.query(
    `
    SELECT
      user_id,
      name,
      email
    FROM users
    WHERE user_id = $1
    `,
    [userId]
  );

  return result.rows[0];
}

module.exports = {
  getUserById,
};