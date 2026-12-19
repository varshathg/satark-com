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

abstract class IntegrationStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IntegrationStatus._({
    required this.name,
    required this.role,
    required this.configured,
    required this.required,
    required this.fallbackAvailable,
  });

  factory IntegrationStatus({
    required String name,
    required String role,
    required bool configured,
    required bool required,
    required bool fallbackAvailable,
  }) = _IntegrationStatusImpl;

  factory IntegrationStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return IntegrationStatus(
      name: jsonSerialization['name'] as String,
      role: jsonSerialization['role'] as String,
      configured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['configured'],
      ),
      required: _isc.BoolJsonExtension.fromJson(jsonSerialization['required']),
      fallbackAvailable: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['fallbackAvailable'],
      ),
    );
  }

  String name;

  String role;

  bool configured;

  bool required;

  bool fallbackAvailable;

  /// Returns a shallow copy of this [IntegrationStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IntegrationStatus copyWith({
    String? name,
    String? role,
    bool? configured,
    bool? required,
    bool? fallbackAvailable,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IntegrationStatus',
      'name': name,
      'role': role,
      'configured': configured,
      'required': required,
      'fallbackAvailable': fallbackAvailable,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IntegrationStatus',
      'name': name,
      'role': role,
      'configured': configured,
      'required': required,
      'fallbackAvailable': fallbackAvailable,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _IntegrationStatusImpl extends IntegrationStatus {
  _IntegrationStatusImpl({
    required String name,
    required String role,
    required bool configured,
    required bool required,
    required bool fallbackAvailable,
  }) : super._(
         name: name,
         role: role,
         configured: configured,
         required: required,
         fallbackAvailable: fallbackAvailable,
       );

  /// Returns a shallow copy of this [IntegrationStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IntegrationStatus copyWith({
    String? name,
    String? role,
    bool? configured,
    bool? required,
    bool? fallbackAvailable,
  }) {
    return IntegrationStatus(
      name: name ?? this.name,
      role: role ?? this.role,
      configured: configured ?? this.configured,
      required: required ?? this.required,
      fallbackAvailable: fallbackAvailable ?? this.fallbackAvailable,
    );
  }
}
