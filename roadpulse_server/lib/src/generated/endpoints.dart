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
import 'package:roadpulse_server/src/generated/pothole_severity.dart'
    as _i72u0bo5;
import 'package:roadpulse_server/src/generated/pothole_status.dart'
    as _i0c6gwis;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/pothole_endpoint.dart' as _idt93g21;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'pothole': _idt93g21.PotholeEndpoint()
        ..initialize(
          server,
          'pothole',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['pothole'] = _is.EndpointConnector(
      name: 'pothole',
      endpoint: endpoints['pothole']!,
      methodConnectors: {
        'reportTremble': _is.MethodConnector(
          name: 'reportTremble',
          params: {
            'peakGForce': _is.ParameterDescription(
              name: 'peakGForce',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'roadLabel': _is.ParameterDescription(
              name: 'roadLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'vehicleLabel': _is.ParameterDescription(
              name: 'vehicleLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'speedKmh': _is.ParameterDescription(
              name: 'speedKmh',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'journeyId': _is.ParameterDescription(
              name: 'journeyId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .reportTremble(
                    session,
                    params['peakGForce'],
                    params['roadLabel'],
                    params['vehicleLabel'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    speedKmh: params['speedKmh'],
                    journeyId: params['journeyId'],
                  ),
        ),
        'listEvents': _is.MethodConnector(
          name: 'listEvents',
          params: {
            'severityFilter': _is.ParameterDescription(
              name: 'severityFilter',
              type: _is.getType<_i72u0bo5.PotholeSeverity?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .listEvents(
                    session,
                    severityFilter: params['severityFilter'],
                    limit: params['limit'],
                  ),
        ),
        'getSummary': _is.MethodConnector(
          name: 'getSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .getSummary(session),
        ),
        'updateStatus': _is.MethodConnector(
          name: 'updateStatus',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i0c6gwis.PotholeStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .updateStatus(
                    session,
                    params['id'],
                    params['status'],
                  ),
        ),
        'deleteEvent': _is.MethodConnector(
          name: 'deleteEvent',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .deleteEvent(
                    session,
                    params['id'],
                  ),
        ),
        'exportGovtCsv': _is.MethodConnector(
          name: 'exportGovtCsv',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .exportGovtCsv(session),
        ),
        'exportGovtGeoJson': _is.MethodConnector(
          name: 'exportGovtGeoJson',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .exportGovtGeoJson(session),
        ),
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .seedDemoData(session),
        ),
        'watchLiveUpdates': _is.MethodStreamConnector(
          name: 'watchLiveUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['pothole'] as _idt93g21.PotholeEndpoint)
                  .watchLiveUpdates(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
