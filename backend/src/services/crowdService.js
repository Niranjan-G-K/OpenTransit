const repository = require("../repositories/crowdRepository");
const { getIO } = require("../socket/socketManager");
const { emitCrowdUpdated } = require("../socket/socketEvents");

async function reportCrowd(busId, status) {
  const report = await repository.reportCrowd(busId, status);

  emitCrowdUpdated(getIO(), {
    busId,
    status,
    reportedAt: report.reported_at,
  });

  return report;
}

async function getLatestCrowd(busId) {
  return repository.getLatestCrowd(busId);
}

module.exports = {
  reportCrowd,
  getLatestCrowd,
};
