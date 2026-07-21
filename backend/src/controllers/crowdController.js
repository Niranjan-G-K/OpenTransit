const crowdService = require("../services/crowdService");

async function reportCrowd(req, res) {
  try {
    const { busId } = req.params;
    const { status } = req.body;

    if (!status) {
      return res.status(400).json({
        message: "Status is required",
      });
    }

    const report = await crowdService.reportCrowd(
      Number(busId),
      status
    );

    return res.status(201).json(report);
  } catch (err) {
    console.error(err);

    return res.status(500).json({
      message: "Unable to report crowd",
    });
  }
}

async function getLatestCrowd(req, res) {
  try {
    const { busId } = req.params;

    const crowd = await crowdService.getLatestCrowd(
      Number(busId)
    );

    if (!crowd) {
      return res.status(404).json({
        message: "No crowd reports found",
      });
    }

    return res.json(crowd);
  } catch (err) {
    console.error(err);

    return res.status(500).json({
      message: "Unable to fetch crowd status",
    });
  }
}

module.exports = {
  reportCrowd,
  getLatestCrowd,
};