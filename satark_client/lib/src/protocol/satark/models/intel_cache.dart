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

abstract class IntelCache
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IntelCache._({
    this.id,
    required this.cacheKey,
    required this.provider,
    required this.payloadJson,
    required this.expiresAt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory IntelCache({
    int? id,
    required String cacheKey,
    required String provider,
    required String payloadJson,
    required DateTime expiresAt,
    DateTime? createdAt,
  }) = _IntelCacheImpl;

  factory IntelCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return IntelCache(
      id: jsonSerialization['id'] as int?,
      cacheKey: jsonSerialization['cacheKey'] as String,
      provider: jsonSerialization['provider'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String cacheKey;

  String provider;

  String payloadJson;

  DateTime expiresAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [IntelCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IntelCache copyWith({
    int? id,
    String? cacheKey,
    String? provider,
    String? payloadJson,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IntelCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'provider': provider,
      'payloadJson': payloadJson,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IntelCache',
      if (id != null) 'id': id,
      'cacheKey': cacheKey,
      'provider': provider,
      'payloadJson': payloadJson,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IntelCacheImpl extends IntelCache {
  _IntelCacheImpl({
    int? id,
    required String cacheKey,
    required String provider,
    required String payloadJson,
    required DateTime expiresAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         cacheKey: cacheKey,
         provider: provider,
         payloadJson: payloadJson,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [IntelCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IntelCache copyWith({
    Object? id = _Undefined,
    String? cacheKey,
    String? provider,
    String? payloadJson,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return IntelCache(
      id: id is int? ? id : this.id,
      cacheKey: cacheKey ?? this.cacheKey,
      provider: provider ?? this.provider,
      payloadJson: payloadJson ?? this.payloadJson,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
