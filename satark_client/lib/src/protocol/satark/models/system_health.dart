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

abstract class SystemHealth
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SystemHealth._({
    required this.status,
    required this.service,
    required this.serverpodVersion,
    required this.databaseConnected,
    required this.mode,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  factory SystemHealth({
    required String status,
    required String service,
    required String serverpodVersion,
    required bool databaseConnected,
    required String mode,
    DateTime? timestamp,
  }) = _SystemHealthImpl;

  factory SystemHealth.fromJson(Map<String, dynamic> jsonSerialization) {
    return SystemHealth(
      status: jsonSerialization['status'] as String,
      service: jsonSerialization['service'] as String,
      serverpodVersion: jsonSerialization['serverpodVersion'] as String,
      databaseConnected: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['databaseConnected'],
      ),
      mode: jsonSerialization['mode'] as String,
      timestamp: jsonSerialization['timestamp'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
    );
  }

  String status;

  String service;

  String serverpodVersion;

  bool databaseConnected;

  String mode;

  DateTime timestamp;

  /// Returns a shallow copy of this [SystemHealth]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SystemHealth copyWith({
    String? status,
    String? service,
    String? serverpodVersion,
    bool? databaseConnected,
    String? mode,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SystemHealth',
      'status': status,
      'service': service,
      'serverpodVersion': serverpodVersion,
      'databaseConnected': databaseConnected,
      'mode': mode,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SystemHealth',
      'status': status,
      'service': service,
      'serverpodVersion': serverpodVersion,
      'databaseConnected': databaseConnected,
      'mode': mode,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SystemHealthImpl extends SystemHealth {
  _SystemHealthImpl({
    required String status,
    required String service,
    required String serverpodVersion,
    required bool databaseConnected,
    required String mode,
    DateTime? timestamp,
  }) : super._(
         status: status,
         service: service,
         serverpodVersion: serverpodVersion,
         databaseConnected: databaseConnected,
         mode: mode,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [SystemHealth]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SystemHealth copyWith({
    String? status,
    String? service,
    String? serverpodVersion,
    bool? databaseConnected,
    String? mode,
    DateTime? timestamp,
  }) {
    return SystemHealth(
      status: status ?? this.status,
      service: service ?? this.service,
      serverpodVersion: serverpodVersion ?? this.serverpodVersion,
      databaseConnected: databaseConnected ?? this.databaseConnected,
      mode: mode ?? this.mode,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
