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

abstract class ThreatCampaign
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ThreatCampaign._({
    this.id,
    required this.fingerprintHash,
    required this.scamCategory,
    required this.title,
    required this.samplePattern,
    this.senderPattern,
    this.domainPattern,
    this.vpaPattern,
    required this.severity,
    bool? isSampleIntel,
    int? reportCount,
    DateTime? firstSeenAt,
    DateTime? lastSeenAt,
  }) : isSampleIntel = isSampleIntel ?? false,
       reportCount = reportCount ?? 1,
       firstSeenAt = firstSeenAt ?? DateTime.now(),
       lastSeenAt = lastSeenAt ?? DateTime.now();

  factory ThreatCampaign({
    int? id,
    required String fingerprintHash,
    required String scamCategory,
    required String title,
    required String samplePattern,
    String? senderPattern,
    String? domainPattern,
    String? vpaPattern,
    required String severity,
    bool? isSampleIntel,
    int? reportCount,
    DateTime? firstSeenAt,
    DateTime? lastSeenAt,
  }) = _ThreatCampaignImpl;

  factory ThreatCampaign.fromJson(Map<String, dynamic> jsonSerialization) {
    return ThreatCampaign(
      id: jsonSerialization['id'] as int?,
      fingerprintHash: jsonSerialization['fingerprintHash'] as String,
      scamCategory: jsonSerialization['scamCategory'] as String,
      title: jsonSerialization['title'] as String,
      samplePattern: jsonSerialization['samplePattern'] as String,
      senderPattern: jsonSerialization['senderPattern'] as String?,
      domainPattern: jsonSerialization['domainPattern'] as String?,
      vpaPattern: jsonSerialization['vpaPattern'] as String?,
      severity: jsonSerialization['severity'] as String,
      isSampleIntel: jsonSerialization['isSampleIntel'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSampleIntel']),
      reportCount: jsonSerialization['reportCount'] as int?,
      firstSeenAt: jsonSerialization['firstSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['firstSeenAt'],
            ),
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

  String fingerprintHash;

  String scamCategory;

  String title;

  String samplePattern;

  String? senderPattern;

  String? domainPattern;

  String? vpaPattern;

  String severity;

  bool isSampleIntel;

  int reportCount;

  DateTime firstSeenAt;

  DateTime lastSeenAt;

  /// Returns a shallow copy of this [ThreatCampaign]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ThreatCampaign copyWith({
    int? id,
    String? fingerprintHash,
    String? scamCategory,
    String? title,
    String? samplePattern,
    String? senderPattern,
    String? domainPattern,
    String? vpaPattern,
    String? severity,
    bool? isSampleIntel,
    int? reportCount,
    DateTime? firstSeenAt,
    DateTime? lastSeenAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ThreatCampaign',
      if (id != null) 'id': id,
      'fingerprintHash': fingerprintHash,
      'scamCategory': scamCategory,
      'title': title,
      'samplePattern': samplePattern,
      if (senderPattern != null) 'senderPattern': senderPattern,
      if (domainPattern != null) 'domainPattern': domainPattern,
      if (vpaPattern != null) 'vpaPattern': vpaPattern,
      'severity': severity,
      'isSampleIntel': isSampleIntel,
      'reportCount': reportCount,
      'firstSeenAt': firstSeenAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ThreatCampaign',
      if (id != null) 'id': id,
      'fingerprintHash': fingerprintHash,
      'scamCategory': scamCategory,
      'title': title,
      'samplePattern': samplePattern,
      if (senderPattern != null) 'senderPattern': senderPattern,
      if (domainPattern != null) 'domainPattern': domainPattern,
      if (vpaPattern != null) 'vpaPattern': vpaPattern,
      'severity': severity,
      'isSampleIntel': isSampleIntel,
      'reportCount': reportCount,
      'firstSeenAt': firstSeenAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ThreatCampaignImpl extends ThreatCampaign {
  _ThreatCampaignImpl({
    int? id,
    required String fingerprintHash,
    required String scamCategory,
    required String title,
    required String samplePattern,
    String? senderPattern,
    String? domainPattern,
    String? vpaPattern,
    required String severity,
    bool? isSampleIntel,
    int? reportCount,
    DateTime? firstSeenAt,
    DateTime? lastSeenAt,
  }) : super._(
         id: id,
         fingerprintHash: fingerprintHash,
         scamCategory: scamCategory,
         title: title,
         samplePattern: samplePattern,
         senderPattern: senderPattern,
         domainPattern: domainPattern,
         vpaPattern: vpaPattern,
         severity: severity,
         isSampleIntel: isSampleIntel,
         reportCount: reportCount,
         firstSeenAt: firstSeenAt,
         lastSeenAt: lastSeenAt,
       );

  /// Returns a shallow copy of this [ThreatCampaign]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ThreatCampaign copyWith({
    Object? id = _Undefined,
    String? fingerprintHash,
    String? scamCategory,
    String? title,
    String? samplePattern,
    Object? senderPattern = _Undefined,
    Object? domainPattern = _Undefined,
    Object? vpaPattern = _Undefined,
    String? severity,
    bool? isSampleIntel,
    int? reportCount,
    DateTime? firstSeenAt,
    DateTime? lastSeenAt,
  }) {
    return ThreatCampaign(
      id: id is int? ? id : this.id,
      fingerprintHash: fingerprintHash ?? this.fingerprintHash,
      scamCategory: scamCategory ?? this.scamCategory,
      title: title ?? this.title,
      samplePattern: samplePattern ?? this.samplePattern,
      senderPattern: senderPattern is String?
          ? senderPattern
          : this.senderPattern,
      domainPattern: domainPattern is String?
          ? domainPattern
          : this.domainPattern,
      vpaPattern: vpaPattern is String? ? vpaPattern : this.vpaPattern,
      severity: severity ?? this.severity,
      isSampleIntel: isSampleIntel ?? this.isSampleIntel,
      reportCount: reportCount ?? this.reportCount,
      firstSeenAt: firstSeenAt ?? this.firstSeenAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}
