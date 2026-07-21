const express = require("express");

const router = express.Router();

const locationController = require("../controllers/locationController");

router.get("/", locationController.getAllLocations);

router.put("/:busId", locationController.updateLocation);

module.exports = router;