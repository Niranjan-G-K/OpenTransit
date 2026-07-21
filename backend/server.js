const http = require("http");

const app = require("./src/app");
const { initializeSocket } = require("./src/socket/socketManager");
const {
  startLocationSimulation,
} = require("./src/utils/locationSimulator");

const PORT = process.env.PORT || 3000;

// Create HTTP Server
const server = http.createServer(app);

// Initialize Socket.IO
initializeSocket(server);

// Start Bus Location Simulator
startLocationSimulation();

// Start Server
server.listen(PORT, () => {
  console.log(`🚀 Server running on port ${PORT}`);
  console.log("📡 Socket.IO initialized");
});