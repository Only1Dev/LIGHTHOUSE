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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'pothole_severity.dart' as _iv9xdoe7;
import 'pothole_status.dart' as _i12q5svj;

abstract class PotholeEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PotholeEvent._({
    this.id,
    this.latitude,
    this.longitude,
    required this.peakGForce,
    required this.severity,
    this.speedKmh,
    required this.roadLabel,
    required this.vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    this.journeyId,
    DateTime? createdAt,
    DateTime? lastHitAt,
  }) : status = status ?? _i12q5svj.PotholeStatus.reported,
       hitCount = hitCount ?? 1,
       createdAt = createdAt ?? DateTime.now(),
       lastHitAt = lastHitAt ?? DateTime.now();

  factory PotholeEvent({
    int? id,
    double? latitude,
    double? longitude,
    required double peakGForce,
    required _iv9xdoe7.PotholeSeverity severity,
    double? speedKmh,
    required String roadLabel,
    required String vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    String? journeyId,
    DateTime? createdAt,
    DateTime? lastHitAt,
  }) = _PotholeEventImpl;

  factory PotholeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PotholeEvent(
      id: jsonSerialization['id'] as int?,
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      peakGForce: (jsonSerialization['peakGForce'] as num).toDouble(),
      severity: _iv9xdoe7.PotholeSeverity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      speedKmh: (jsonSerialization['speedKmh'] as num?)?.toDouble(),
      roadLabel: jsonSerialization['roadLabel'] as String,
      vehicleLabel: jsonSerialization['vehicleLabel'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i12q5svj.PotholeStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      hitCount: jsonSerialization['hitCount'] as int?,
      journeyId: jsonSerialization['journeyId'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastHitAt: jsonSerialization['lastHitAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['lastHitAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  double? latitude;

  double? longitude;

  double peakGForce;

  _iv9xdoe7.PotholeSeverity severity;

  double? speedKmh;

  String roadLabel;

  String vehicleLabel;

  _i12q5svj.PotholeStatus status;

  int hitCount;

  String? journeyId;

  DateTime createdAt;

  DateTime lastHitAt;

  /// Returns a shallow copy of this [PotholeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PotholeEvent copyWith({
    int? id,
    double? latitude,
    double? longitude,
    double? peakGForce,
    _iv9xdoe7.PotholeSeverity? severity,
    double? speedKmh,
    String? roadLabel,
    String? vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    String? journeyId,
    DateTime? createdAt,
    DateTime? lastHitAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PotholeEvent',
      if (id != null) 'id': id,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'peakGForce': peakGForce,
      'severity': severity.toJson(),
      if (speedKmh != null) 'speedKmh': speedKmh,
      'roadLabel': roadLabel,
      'vehicleLabel': vehicleLabel,
      'status': status.toJson(),
      'hitCount': hitCount,
      if (journeyId != null) 'journeyId': journeyId,
      'createdAt': createdAt.toJson(),
      'lastHitAt': lastHitAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PotholeEvent',
      if (id != null) 'id': id,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'peakGForce': peakGForce,
      'severity': severity.toJson(),
      if (speedKmh != null) 'speedKmh': speedKmh,
      'roadLabel': roadLabel,
      'vehicleLabel': vehicleLabel,
      'status': status.toJson(),
      'hitCount': hitCount,
      if (journeyId != null) 'journeyId': journeyId,
      'createdAt': createdAt.toJson(),
      'lastHitAt': lastHitAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PotholeEventImpl extends PotholeEvent {
  _PotholeEventImpl({
    int? id,
    double? latitude,
    double? longitude,
    required double peakGForce,
    required _iv9xdoe7.PotholeSeverity severity,
    double? speedKmh,
    required String roadLabel,
    required String vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    String? journeyId,
    DateTime? createdAt,
    DateTime? lastHitAt,
  }) : super._(
         id: id,
         latitude: latitude,
         longitude: longitude,
         peakGForce: peakGForce,
         severity: severity,
         speedKmh: speedKmh,
         roadLabel: roadLabel,
         vehicleLabel: vehicleLabel,
         status: status,
         hitCount: hitCount,
         journeyId: journeyId,
         createdAt: createdAt,
         lastHitAt: lastHitAt,
       );

  /// Returns a shallow copy of this [PotholeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PotholeEvent copyWith({
    Object? id = _Undefined,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    double? peakGForce,
    _iv9xdoe7.PotholeSeverity? severity,
    Object? speedKmh = _Undefined,
    String? roadLabel,
    String? vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    Object? journeyId = _Undefined,
    DateTime? createdAt,
    DateTime? lastHitAt,
  }) {
    return PotholeEvent(
      id: id is int? ? id : this.id,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      peakGForce: peakGForce ?? this.peakGForce,
      severity: severity ?? this.severity,
      speedKmh: speedKmh is double? ? speedKmh : this.speedKmh,
      roadLabel: roadLabel ?? this.roadLabel,
      vehicleLabel: vehicleLabel ?? this.vehicleLabel,
      status: status ?? this.status,
      hitCount: hitCount ?? this.hitCount,
      journeyId: journeyId is String? ? journeyId : this.journeyId,
      createdAt: createdAt ?? this.createdAt,
      lastHitAt: lastHitAt ?? this.lastHitAt,
    );
  }
}
