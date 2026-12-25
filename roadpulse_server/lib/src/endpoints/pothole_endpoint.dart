import 'dart:convert';
import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Ingests phone accelerometer tremble events, clusters nearby repeat hits
/// for government maintenance prioritization, streams live updates, and
/// exports Google Maps / PWD-ready CSV & GeoJSON datasets.
class PotholeEndpoint extends Endpoint {
  static const _channel = 'roadpulse_live';

  /// Real-time Serverpod stream notifying connected dashboards immediately.
  Stream<PotholeUpdate> watchLiveUpdates(Session session) async* {
    final stream = session.messages.createStream<PotholeUpdate>(_channel);
    await for (final update in stream) {
      yield update;
    }
  }

  /// Reports a tremble/shock detected by a vehicle's phone sensor.
  /// Nearby repeat detections (~45m) automatically cluster into one hotspot
  /// with an incremented [hitCount] and max [peakGForce].
  Future<PotholeEvent> reportTremble(
    Session session,
    double peakGForce,
    String roadLabel,
    String vehicleLabel, {
    double? latitude,
    double? longitude,
    double? speedKmh,
    String? journeyId,
  }) async {
    final cleanG = peakGForce.clamp(0.1, 20.0);
    final severity = _classifySeverity(cleanG);
    final cleanRoad = roadLabel.trim().isEmpty
        ? (latitude != null && longitude != null
              ? '${latitude.toStringAsFixed(4)}, ${longitude.toStringAsFixed(4)}'
              : 'Unmapped Road Segment')
        : roadLabel.trim();
    final cleanVehicle = vehicleLabel.trim().isEmpty
        ? 'Survey Vehicle'
        : vehicleLabel.trim();
    final now = DateTime.now().toUtc();

    // Cluster nearby repeat hits (~45m radius) when GPS coordinates exist.
    if (latitude != null && longitude != null) {
      final recent = await PotholeEvent.db.find(
        session,
        where: (t) => t.status.notEquals(PotholeStatus.repaired),
        orderBy: (t) => t.lastHitAt.desc(),
        limit: 100,
      );
      for (final existing in recent) {
        final exLat = existing.latitude;
        final exLng = existing.longitude;
        if (exLat == null || exLng == null) continue;
        if ((exLat - latitude).abs() <= 0.0004 &&
            (exLng - longitude).abs() <= 0.0004) {
          final mergedPeak = math.max(existing.peakGForce, cleanG);
          final mergedSeverity = _classifySeverity(mergedPeak);
          final updated = await PotholeEvent.db.updateRow(
            session,
            existing.copyWith(
              hitCount: existing.hitCount + 1,
              peakGForce: mergedPeak,
              severity: mergedSeverity,
              lastHitAt: now,
              speedKmh: speedKmh ?? existing.speedKmh,
            ),
          );
          await session.messages.postMessage(
            _channel,
            PotholeUpdate(eventId: updated.id!, action: 'clustered'),
          );
          return updated;
        }
      }
    }

    final created = await PotholeEvent.db.insertRow(
      session,
      PotholeEvent(
        latitude: latitude,
        longitude: longitude,
        peakGForce: cleanG,
        severity: severity,
        speedKmh: speedKmh,
        roadLabel: cleanRoad,
        vehicleLabel: cleanVehicle,
        status: PotholeStatus.reported,
        hitCount: 1,
        journeyId: journeyId,
        createdAt: now,
        lastHitAt: now,
      ),
    );
    await session.messages.postMessage(
      _channel,
      PotholeUpdate(eventId: created.id!, action: 'created'),
    );
    return created;
  }

  /// Lists pothole hotspots sorted by most recently hit.
  Future<List<PotholeEvent>> listEvents(
    Session session, {
    PotholeSeverity? severityFilter,
    required int limit,
  }) async {
    final safeLimit = limit.clamp(1, 200);
    return PotholeEvent.db.find(
      session,
      where: severityFilter != null
          ? (t) => t.severity.equals(severityFilter)
          : null,
      orderBy: (t) => t.lastHitAt.desc(),
      limit: safeLimit,
    );
  }

  /// Returns fleet/municipality summary KPIs.
  Future<RoadSummary> getSummary(Session session) async {
    final all = await PotholeEvent.db.find(session, limit: 500);
    var severe = 0;
    var moderate = 0;
    var minor = 0;
    var hits = 0;
    var repaired = 0;
    var gSum = 0.0;

    for (final e in all) {
      hits += e.hitCount;
      gSum += e.peakGForce;
      if (e.status == PotholeStatus.repaired) repaired++;
      switch (e.severity) {
        case PotholeSeverity.severe:
          severe++;
        case PotholeSeverity.moderate:
          moderate++;
        case PotholeSeverity.minor:
          minor++;
      }
    }

    return RoadSummary(
      totalEvents: all.length,
      severeCount: severe,
      moderateCount: moderate,
      minorCount: minor,
      totalHits: hits,
      repairedCount: repaired,
      avgPeakGForce: all.isEmpty ? 0.0 : gSum / all.length,
    );
  }

  /// Updates municipal maintenance workflow status.
  Future<PotholeEvent> updateStatus(
    Session session,
    int id,
    PotholeStatus status,
  ) async {
    final existing = await PotholeEvent.db.findById(session, id);
    if (existing == null) {
      throw Exception('Pothole event $id not found');
    }
    final updated = await PotholeEvent.db.updateRow(
      session,
      existing.copyWith(status: status),
    );
    await session.messages.postMessage(
      _channel,
      PotholeUpdate(eventId: id, action: 'updated'),
    );
    return updated;
  }

  /// Deletes a record (e.g., false positive during testing).
  Future<void> deleteEvent(Session session, int id) async {
    final existing = await PotholeEvent.db.findById(session, id);
    if (existing == null) return;
    await PotholeEvent.db.deleteRow(session, existing);
    await session.messages.postMessage(
      _channel,
      PotholeUpdate(eventId: id, action: 'deleted'),
    );
  }

  /// Exports government/PWD maintenance dataset as CSV (Google Maps My Maps compatible).
  Future<String> exportGovtCsv(Session session) async {
    final rows = await PotholeEvent.db.find(
      session,
      orderBy: (t) => t.lastHitAt.desc(),
      limit: 500,
    );

    final buf = StringBuffer()
      ..writeln(
        'id,latitude,longitude,severity,status,hit_count,peak_g_force,speed_kmh,priority_score,road_label,vehicle_label,first_reported_utc,last_hit_utc',
      );
    for (final e in rows) {
      final score = _priorityScore(e);
      buf.writeln(
        [
          e.id ?? '',
          e.latitude?.toStringAsFixed(6) ?? '',
          e.longitude?.toStringAsFixed(6) ?? '',
          e.severity.name,
          e.status.name,
          e.hitCount,
          e.peakGForce.toStringAsFixed(2),
          e.speedKmh?.toStringAsFixed(1) ?? '',
          score.toStringAsFixed(1),
          _csvCell(e.roadLabel),
          _csvCell(e.vehicleLabel),
          e.createdAt.toUtc().toIso8601String(),
          e.lastHitAt.toUtc().toIso8601String(),
        ].join(','),
      );
    }
    return buf.toString();
  }

  /// Exports valid GeoJSON FeatureCollection for direct Google Maps / GIS ingestion.
  Future<String> exportGovtGeoJson(Session session) async {
    final rows = await PotholeEvent.db.find(
      session,
      orderBy: (t) => t.lastHitAt.desc(),
      limit: 500,
    );

    final features = <Map<String, dynamic>>[];
    for (final e in rows) {
      if (e.latitude == null || e.longitude == null) continue;
      features.add({
        'type': 'Feature',
        'geometry': {
          'type': 'Point',
          'coordinates': [e.longitude, e.latitude],
        },
        'properties': {
          'id': e.id,
          'road_label': e.roadLabel,
          'severity': e.severity.name,
          'status': e.status.name,
          'hit_count': e.hitCount,
          'peak_g_force': double.parse(e.peakGForce.toStringAsFixed(2)),
          'speed_kmh': e.speedKmh,
          'priority_score': double.parse(_priorityScore(e).toStringAsFixed(1)),
          'vehicle_label': e.vehicleLabel,
          'last_hit_utc': e.lastHitAt.toUtc().toIso8601String(),
        },
      });
    }

    return const JsonEncoder.withIndent('  ').convert({
      'type': 'FeatureCollection',
      'metadata': {
        'source': 'RoadPulse Crowd-Sensed Road Telemetry',
        'generated_utc': DateTime.now().toUtc().toIso8601String(),
        'total_mapped_features': features.length,
      },
      'features': features,
    });
  }

  /// Seeds sample road hotspots for instant dashboard demo preview.
  Future<int> seedDemoData(Session session) async {
    final samples = <PotholeEvent>[
      PotholeEvent(
        latitude: 28.5355,
        longitude: 77.3910,
        peakGForce: 3.1,
        severity: PotholeSeverity.severe,
        speedKmh: 48,
        roadLabel: 'Noida-Greater Noida Expwy KM 6',
        vehicleLabel: 'DL-04-CA-1120',
        status: PotholeStatus.verified,
        hitCount: 14,
      ),
      PotholeEvent(
        latitude: 28.5672,
        longitude: 77.3210,
        peakGForce: 2.3,
        severity: PotholeSeverity.moderate,
        speedKmh: 36,
        roadLabel: 'DND Flyway Approach Ramp',
        vehicleLabel: 'UP-16-BT-4402',
        status: PotholeStatus.reported,
        hitCount: 7,
      ),
      PotholeEvent(
        latitude: 28.6279,
        longitude: 77.3649,
        peakGForce: 1.55,
        severity: PotholeSeverity.minor,
        speedKmh: 28,
        roadLabel: 'Sector 62 Service Lane',
        vehicleLabel: 'UP-16-CR-9021',
        status: PotholeStatus.reported,
        hitCount: 3,
      ),
      PotholeEvent(
        latitude: 28.5494,
        longitude: 77.3333,
        peakGForce: 2.85,
        severity: PotholeSeverity.severe,
        speedKmh: 52,
        roadLabel: 'Mahamaya Flyover Exit',
        vehicleLabel: 'DL-01-TA-7789',
        status: PotholeStatus.dispatched,
        hitCount: 11,
      ),
    ];

    for (final s in samples) {
      await PotholeEvent.db.insertRow(session, s);
    }
    await session.messages.postMessage(
      _channel,
      PotholeUpdate(eventId: 0, action: 'created'),
    );
    return samples.length;
  }

  static PotholeSeverity _classifySeverity(double g) {
    if (g >= 2.6) return PotholeSeverity.severe;
    if (g >= 1.8) return PotholeSeverity.moderate;
    return PotholeSeverity.minor;
  }

  static double _priorityScore(PotholeEvent e) {
    final sevWeight = switch (e.severity) {
      PotholeSeverity.severe => 3.0,
      PotholeSeverity.moderate => 2.0,
      PotholeSeverity.minor => 1.0,
    };
    return (e.peakGForce * sevWeight) + (e.hitCount * 0.8);
  }

  static String _csvCell(String raw) {
    final escaped = raw.replaceAll('"', '""');
    return '"$escaped"';
  }
}
