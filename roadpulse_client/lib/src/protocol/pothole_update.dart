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

abstract class PotholeUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PotholeUpdate._({
    required this.eventId,
    required this.action,
  });

  factory PotholeUpdate({
    required int eventId,
    required String action,
  }) = _PotholeUpdateImpl;

  factory PotholeUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return PotholeUpdate(
      eventId: jsonSerialization['eventId'] as int,
      action: jsonSerialization['action'] as String,
    );
  }

  int eventId;

  String action;

  /// Returns a shallow copy of this [PotholeUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PotholeUpdate copyWith({
    int? eventId,
    String? action,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PotholeUpdate',
      'eventId': eventId,
      'action': action,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PotholeUpdate',
      'eventId': eventId,
      'action': action,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PotholeUpdateImpl extends PotholeUpdate {
  _PotholeUpdateImpl({
    required int eventId,
    required String action,
  }) : super._(
         eventId: eventId,
         action: action,
       );

  /// Returns a shallow copy of this [PotholeUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PotholeUpdate copyWith({
    int? eventId,
    String? action,
  }) {
    return PotholeUpdate(
      eventId: eventId ?? this.eventId,
      action: action ?? this.action,
    );
  }
}
