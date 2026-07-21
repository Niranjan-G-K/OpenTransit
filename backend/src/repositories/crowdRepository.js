const pool = require("../config/db");

async function reportCrowd(busId, status) {
  const result = await pool.query(
    `
    INSERT INTO crowd_reports(bus_id,crowd_status)
    VALUES($1,$2)
    RETURNING *;
`,
    [busId, status]
  );

  return result.rows[0];
}

async function getLatestCrowd(busId) {
  const result = await pool.query(
    `
SELECT *
FROM crowd_reports
WHERE bus_id=$1
ORDER BY reported_at DESC
LIMIT 1;
`,
    [busId]
  );

  return result.rows[0];
}

module.exports = {
  reportCrowd,
  getLatestCrowd,
};