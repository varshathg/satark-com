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

abstract class ThreatEntity
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ThreatEntity._({
    this.id,
    required this.entityType,
    required this.maskedValue,
    required this.valueHash,
    required this.campaignId,
    int? riskWeight,
    int? hitCount,
    DateTime? lastSeenAt,
  }) : riskWeight = riskWeight ?? 50,
       hitCount = hitCount ?? 1,
       lastSeenAt = lastSeenAt ?? DateTime.now();

  factory ThreatEntity({
    int? id,
    required String entityType,
    required String maskedValue,
    required String valueHash,
    required int campaignId,
    int? riskWeight,
    int? hitCount,
    DateTime? lastSeenAt,
  }) = _ThreatEntityImpl;

  factory ThreatEntity.fromJson(Map<String, dynamic> jsonSerialization) {
    return ThreatEntity(
      id: jsonSerialization['id'] as int?,
      entityType: jsonSerialization['entityType'] as String,
      maskedValue: jsonSerialization['maskedValue'] as String,
      valueHash: jsonSerialization['valueHash'] as String,
      campaignId: jsonSerialization['campaignId'] as int,
      riskWeight: jsonSerialization['riskWeight'] as int?,
      hitCount: jsonSerialization['hitCount'] as int?,
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSeenAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String entityType;

  String maskedValue;

  String valueHash;

  int campaignId;

  int riskWeight;

  int hitCount;

  DateTime lastSeenAt;

  /// Returns a shallow copy of this [ThreatEntity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ThreatEntity copyWith({
    int? id,
    String? entityType,
    String? maskedValue,
    String? valueHash,
    int? campaignId,
    int? riskWeight,
    int? hitCount,
    DateTime? lastSeenAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ThreatEntity',
      if (id != null) 'id': id,
      'entityType': entityType,
      'maskedValue': maskedValue,
      'valueHash': valueHash,
      'campaignId': campaignId,
      'riskWeight': riskWeight,
      'hitCount': hitCount,
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ThreatEntity',
      if (id != null) 'id': id,
      'entityType': entityType,
      'maskedValue': maskedValue,
      'valueHash': valueHash,
      'campaignId': campaignId,
      'riskWeight': riskWeight,
      'hitCount': hitCount,
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ThreatEntityImpl extends ThreatEntity {
  _ThreatEntityImpl({
    int? id,
    required String entityType,
    required String maskedValue,
    required String valueHash,
    required int campaignId,
    int? riskWeight,
    int? hitCount,
    DateTime? lastSeenAt,
  }) : super._(
         id: id,
         entityType: entityType,
         maskedValue: maskedValue,
         valueHash: valueHash,
         campaignId: campaignId,
         riskWeight: riskWeight,
         hitCount: hitCount,
         lastSeenAt: lastSeenAt,
       );

  /// Returns a shallow copy of this [ThreatEntity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ThreatEntity copyWith({
    Object? id = _Undefined,
    String? entityType,
    String? maskedValue,
    String? valueHash,
    int? campaignId,
    int? riskWeight,
    int? hitCount,
    DateTime? lastSeenAt,
  }) {
    return ThreatEntity(
      id: id is int? ? id : this.id,
      entityType: entityType ?? this.entityType,
      maskedValue: maskedValue ?? this.maskedValue,
      valueHash: valueHash ?? this.valueHash,
      campaignId: campaignId ?? this.campaignId,
      riskWeight: riskWeight ?? this.riskWeight,
      hitCount: hitCount ?? this.hitCount,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}
