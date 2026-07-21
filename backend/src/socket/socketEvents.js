const LOCATION_UPDATED = "locationUpdated";
const CROWD_UPDATED = "crowdUpdated";

function normalizeLocationPayload(payload) {
  return {
    busId: Number(payload.busId),
    busNumber: String(payload.busNumber),
    latitude: Number(payload.latitude),
    longitude: Number(payload.longitude),
    speed: Number(payload.speed),
    heading: Number(payload.heading),
  };
}

function normalizeCrowdPayload(payload) {
  return {
    busId: Number(payload.busId),
    status: String(payload.status),
    reportedAt: payload.reportedAt ?? null,
  };
}

function emitLocationUpdated(io, payload) {
  io.emit(LOCATION_UPDATED, normalizeLocationPayload(payload));
}

function emitCrowdUpdated(io, payload) {
  io.emit(CROWD_UPDATED, normalizeCrowdPayload(payload));
}

module.exports = {
  LOCATION_UPDATED,
  CROWD_UPDATED,
  emitLocationUpdated,
  emitCrowdUpdated,
};
