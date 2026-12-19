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

abstract class ScamReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScamReport._({
    this.id,
    required this.scanId,
    this.campaignId,
    required this.exposureLevel,
    this.reporterHash,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ScamReport({
    int? id,
    required int scanId,
    int? campaignId,
    required String exposureLevel,
    String? reporterHash,
    DateTime? createdAt,
  }) = _ScamReportImpl;

  factory ScamReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScamReport(
      id: jsonSerialization['id'] as int?,
      scanId: jsonSerialization['scanId'] as int,
      campaignId: jsonSerialization['campaignId'] as int?,
      exposureLevel: jsonSerialization['exposureLevel'] as String,
      reporterHash: jsonSerialization['reporterHash'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int scanId;

  int? campaignId;

  String exposureLevel;

  String? reporterHash;

  DateTime createdAt;

  /// Returns a shallow copy of this [ScamReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScamReport copyWith({
    int? id,
    int? scanId,
    int? campaignId,
    String? exposureLevel,
    String? reporterHash,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScamReport',
      if (id != null) 'id': id,
      'scanId': scanId,
      if (campaignId != null) 'campaignId': campaignId,
      'exposureLevel': exposureLevel,
      if (reporterHash != null) 'reporterHash': reporterHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScamReport',
      if (id != null) 'id': id,
      'scanId': scanId,
      if (campaignId != null) 'campaignId': campaignId,
      'exposureLevel': exposureLevel,
      if (reporterHash != null) 'reporterHash': reporterHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScamReportImpl extends ScamReport {
  _ScamReportImpl({
    int? id,
    required int scanId,
    int? campaignId,
    required String exposureLevel,
    String? reporterHash,
    DateTime? createdAt,
  }) : super._(
         id: id,
         scanId: scanId,
         campaignId: campaignId,
         exposureLevel: exposureLevel,
         reporterHash: reporterHash,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ScamReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScamReport copyWith({
    Object? id = _Undefined,
    int? scanId,
    Object? campaignId = _Undefined,
    String? exposureLevel,
    Object? reporterHash = _Undefined,
    DateTime? createdAt,
  }) {
    return ScamReport(
      id: id is int? ? id : this.id,
      scanId: scanId ?? this.scanId,
      campaignId: campaignId is int? ? campaignId : this.campaignId,
      exposureLevel: exposureLevel ?? this.exposureLevel,
      reporterHash: reporterHash is String? ? reporterHash : this.reporterHash,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
