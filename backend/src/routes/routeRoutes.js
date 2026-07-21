const express = require("express");

const router = express.Router();

const routeController = require("../controllers/routeController");

router.get("/:busNumber", routeController.getRoute);

module.exports = router;