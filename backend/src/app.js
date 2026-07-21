const express = require("express");
const cors = require("cors");

const busRoutes = require("./routes/busRoutes");
const authRoutes = require("./routes/authRoutes");
const locationRoutes = require("./routes/locationRoutes");
const routeRoutes = require("./routes/routeRoutes");
const favoriteRoutes = require("./routes/favoriteRoutes");
const crowdRoutes = require("./routes/crowdRoutes");
const userRoutes = require("./routes/userRoutes");



const app = express();

app.use(cors());
app.use(express.json());
app.use("/api/routes", routeRoutes);
app.use("/api/crowd", crowdRoutes);

app.use("/api/favorites", favoriteRoutes);
app.use("/api/users", userRoutes);

app.get("/", (req, res) => {
  res.send("🚍 OpenTransit Backend is Running...");
});

app.use("/api/buses", busRoutes);
app.use("/api/auth", authRoutes);
app.use("/api/bus-locations", locationRoutes);

module.exports = app;