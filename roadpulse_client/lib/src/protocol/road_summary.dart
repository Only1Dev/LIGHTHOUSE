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

abstract class RoadSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoadSummary._({
    required this.totalEvents,
    required this.severeCount,
    required this.moderateCount,
    required this.minorCount,
    required this.totalHits,
    required this.repairedCount,
    required this.avgPeakGForce,
  });

  factory RoadSummary({
    required int totalEvents,
    required int severeCount,
    required int moderateCount,
    required int minorCount,
    required int totalHits,
    required int repairedCount,
    required double avgPeakGForce,
  }) = _RoadSummaryImpl;

  factory RoadSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadSummary(
      totalEvents: jsonSerialization['totalEvents'] as int,
      severeCount: jsonSerialization['severeCount'] as int,
      moderateCount: jsonSerialization['moderateCount'] as int,
      minorCount: jsonSerialization['minorCount'] as int,
      totalHits: jsonSerialization['totalHits'] as int,
      repairedCount: jsonSerialization['repairedCount'] as int,
      avgPeakGForce: (jsonSerialization['avgPeakGForce'] as num).toDouble(),
    );
  }

  int totalEvents;

  int severeCount;

  int moderateCount;

  int minorCount;

  int totalHits;

  int repairedCount;

  double avgPeakGForce;

  /// Returns a shallow copy of this [RoadSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoadSummary copyWith({
    int? totalEvents,
    int? severeCount,
    int? moderateCount,
    int? minorCount,
    int? totalHits,
    int? repairedCount,
    double? avgPeakGForce,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadSummary',
      'totalEvents': totalEvents,
      'severeCount': severeCount,
      'moderateCount': moderateCount,
      'minorCount': minorCount,
      'totalHits': totalHits,
      'repairedCount': repairedCount,
      'avgPeakGForce': avgPeakGForce,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadSummary',
      'totalEvents': totalEvents,
      'severeCount': severeCount,
      'moderateCount': moderateCount,
      'minorCount': minorCount,
      'totalHits': totalHits,
      'repairedCount': repairedCount,
      'avgPeakGForce': avgPeakGForce,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoadSummaryImpl extends RoadSummary {
  _RoadSummaryImpl({
    required int totalEvents,
    required int severeCount,
    required int moderateCount,
    required int minorCount,
    required int totalHits,
    required int repairedCount,
    required double avgPeakGForce,
  }) : super._(
         totalEvents: totalEvents,
         severeCount: severeCount,
         moderateCount: moderateCount,
         minorCount: minorCount,
         totalHits: totalHits,
         repairedCount: repairedCount,
         avgPeakGForce: avgPeakGForce,
       );

  /// Returns a shallow copy of this [RoadSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoadSummary copyWith({
    int? totalEvents,
    int? severeCount,
    int? moderateCount,
    int? minorCount,
    int? totalHits,
    int? repairedCount,
    double? avgPeakGForce,
  }) {
    return RoadSummary(
      totalEvents: totalEvents ?? this.totalEvents,
      severeCount: severeCount ?? this.severeCount,
      moderateCount: moderateCount ?? this.moderateCount,
      minorCount: minorCount ?? this.minorCount,
      totalHits: totalHits ?? this.totalHits,
      repairedCount: repairedCount ?? this.repairedCount,
      avgPeakGForce: avgPeakGForce ?? this.avgPeakGForce,
    );
  }
}
