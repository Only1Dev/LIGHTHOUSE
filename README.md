# RoadPulse

**Crowd-sensed pothole detection from phone tremble sensors, synced live for government road maintenance.**

Built for **Challenge 02: Superpowers in Your Pocket** (LightHouse × Serverpod Hackathon) with Flutter, Serverpod 4, PostgreSQL, and Serverpod Cloud.

## Key Features
- **Live Tremble / Pothole Sensor (`sensors_plus` + `geolocator`):** Continuously monitors phone linear acceleration (`g-force`) during a car journey with configurable trigger threshold, cooldown debounce, live waveform strip, and optional GPS locking.
- **Automatic Hotspot Clustering (Serverpod + PostgreSQL):** Repeat hits within ~45 meters automatically merge into one prioritized hotspot (`hitCount++`, max `peakGForce`, severity escalation) instead of flooding the database with duplicates.
- **Real-Time Live Sync (Serverpod Streams):** Connected government/monitoring dashboards update instantly via `watchLiveUpdates` when any vehicle hits a pothole or updates repair status.
- **Government & Google Maps Ready Exports:** One-tap **CSV** (Google Maps My Maps compatible) and **GeoJSON `FeatureCollection`** exports with priority scores, coordinates, severity, hit counts, and repair statuses.

## Architecture
- `roadpulse_server/` — Serverpod 4 backend, PostgreSQL schema (`pothole_event`), clustering logic, Serverpod Streams, CSV/GeoJSON govt export endpoints.
- `roadpulse_client/` — Generated type-safe Serverpod RPC client.
- `roadpulse_flutter/` — Responsive Warm Ivory Flutter app (`Drive Sensor` + `Govt Ledger`).

## Quick Deploy to Serverpod Cloud
```powershell
serverpod cloud auth login
serverpod cloud launch --timeout 600s
```
