const express = require("express");

const router = express.Router();

const controller = require("../controllers/crowdController");

// Report crowd status
router.post("/:busId", controller.reportCrowd);

// Get latest crowd status
router.get("/:busId", controller.getLatestCrowd);

module.exports = router;