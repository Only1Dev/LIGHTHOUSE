/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:roadpulse_client/src/protocol/greetings/greeting.dart'
    as _ifngmrqm;
import 'package:roadpulse_client/src/protocol/pothole_event.dart' as _ilxz2tyc;
import 'package:roadpulse_client/src/protocol/pothole_severity.dart'
    as _i11gkvux;
import 'package:roadpulse_client/src/protocol/pothole_status.dart' as _inazawm5;
import 'package:roadpulse_client/src/protocol/pothole_update.dart' as _imep8wfa;
import 'package:roadpulse_client/src/protocol/road_summary.dart' as _iotel2r4;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Ingests phone accelerometer tremble events, clusters nearby repeat hits
/// for government maintenance prioritization, streams live updates, and
/// exports Google Maps / PWD-ready CSV & GeoJSON datasets.
/// {@category Endpoint}
class EndpointPothole extends _isc.EndpointRef {
  EndpointPothole(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'pothole';

  /// Real-time Serverpod stream notifying connected dashboards immediately.
  _ida.Stream<_imep8wfa.PotholeUpdate> watchLiveUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_imep8wfa.PotholeUpdate>,
        _imep8wfa.PotholeUpdate
      >(
        'pothole',
        'watchLiveUpdates',
        {},
        {},
      );

  /// Reports a tremble/shock detected by a vehicle's phone sensor.
  /// Nearby repeat detections (~45m) automatically cluster into one hotspot
  /// with an incremented [hitCount] and max [peakGForce].
  _ida.Future<_ilxz2tyc.PotholeEvent> reportTremble(
    double peakGForce,
    String roadLabel,
    String vehicleLabel, {
    double? latitude,
    double? longitude,
    double? speedKmh,
    String? journeyId,
  }) => caller.callServerEndpoint<_ilxz2tyc.PotholeEvent>(
    'pothole',
    'reportTremble',
    {
      'peakGForce': peakGForce,
      'roadLabel': roadLabel,
      'vehicleLabel': vehicleLabel,
      'latitude': latitude,
      'longitude': longitude,
      'speedKmh': speedKmh,
      'journeyId': journeyId,
    },
  );

  /// Lists pothole hotspots sorted by most recently hit.
  _ida.Future<List<_ilxz2tyc.PotholeEvent>> listEvents({
    _i11gkvux.PotholeSeverity? severityFilter,
    required int limit,
  }) => caller.callServerEndpoint<List<_ilxz2tyc.PotholeEvent>>(
    'pothole',
    'listEvents',
    {
      'severityFilter': severityFilter,
      'limit': limit,
    },
  );

  /// Returns fleet/municipality summary KPIs.
  _ida.Future<_iotel2r4.RoadSummary> getSummary() =>
      caller.callServerEndpoint<_iotel2r4.RoadSummary>(
        'pothole',
        'getSummary',
        {},
      );

  /// Updates municipal maintenance workflow status.
  _ida.Future<_ilxz2tyc.PotholeEvent> updateStatus(
    int id,
    _inazawm5.PotholeStatus status,
  ) => caller.callServerEndpoint<_ilxz2tyc.PotholeEvent>(
    'pothole',
    'updateStatus',
    {
      'id': id,
      'status': status,
    },
  );

  /// Deletes a record (e.g., false positive during testing).
  _ida.Future<void> deleteEvent(int id) => caller.callServerEndpoint<void>(
    'pothole',
    'deleteEvent',
    {'id': id},
  );

  /// Exports government/PWD maintenance dataset as CSV (Google Maps My Maps compatible).
  _ida.Future<String> exportGovtCsv() => caller.callServerEndpoint<String>(
    'pothole',
    'exportGovtCsv',
    {},
  );

  /// Exports valid GeoJSON FeatureCollection for direct Google Maps / GIS ingestion.
  _ida.Future<String> exportGovtGeoJson() => caller.callServerEndpoint<String>(
    'pothole',
    'exportGovtGeoJson',
    {},
  );

  /// Seeds sample road hotspots for instant dashboard demo preview.
  _ida.Future<int> seedDemoData() => caller.callServerEndpoint<int>(
    'pothole',
    'seedDemoData',
    {},
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ifngmrqm.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ifngmrqm.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointPothole pothole = EndpointPothole(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'pothole': pothole,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
