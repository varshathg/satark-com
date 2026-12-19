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

abstract class RadarEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RadarEvent._({
    required this.eventType,
    required this.campaignId,
    required this.title,
    required this.scamCategory,
    required this.severity,
    required this.reportCount,
    bool? isSampleIntel,
    this.maskedIndicator,
    DateTime? timestamp,
  }) : isSampleIntel = isSampleIntel ?? false,
       timestamp = timestamp ?? DateTime.now();

  factory RadarEvent({
    required String eventType,
    required int campaignId,
    required String title,
    required String scamCategory,
    required String severity,
    required int reportCount,
    bool? isSampleIntel,
    String? maskedIndicator,
    DateTime? timestamp,
  }) = _RadarEventImpl;

  factory RadarEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RadarEvent(
      eventType: jsonSerialization['eventType'] as String,
      campaignId: jsonSerialization['campaignId'] as int,
      title: jsonSerialization['title'] as String,
      scamCategory: jsonSerialization['scamCategory'] as String,
      severity: jsonSerialization['severity'] as String,
      reportCount: jsonSerialization['reportCount'] as int,
      isSampleIntel: jsonSerialization['isSampleIntel'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSampleIntel']),
      maskedIndicator: jsonSerialization['maskedIndicator'] as String?,
      timestamp: jsonSerialization['timestamp'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
    );
  }

  String eventType;

  int campaignId;

  String title;

  String scamCategory;

  String severity;

  int reportCount;

  bool isSampleIntel;

  String? maskedIndicator;

  DateTime timestamp;

  /// Returns a shallow copy of this [RadarEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RadarEvent copyWith({
    String? eventType,
    int? campaignId,
    String? title,
    String? scamCategory,
    String? severity,
    int? reportCount,
    bool? isSampleIntel,
    String? maskedIndicator,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RadarEvent',
      'eventType': eventType,
      'campaignId': campaignId,
      'title': title,
      'scamCategory': scamCategory,
      'severity': severity,
      'reportCount': reportCount,
      'isSampleIntel': isSampleIntel,
      if (maskedIndicator != null) 'maskedIndicator': maskedIndicator,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RadarEvent',
      'eventType': eventType,
      'campaignId': campaignId,
      'title': title,
      'scamCategory': scamCategory,
      'severity': severity,
      'reportCount': reportCount,
      'isSampleIntel': isSampleIntel,
      if (maskedIndicator != null) 'maskedIndicator': maskedIndicator,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RadarEventImpl extends RadarEvent {
  _RadarEventImpl({
    required String eventType,
    required int campaignId,
    required String title,
    required String scamCategory,
    required String severity,
    required int reportCount,
    bool? isSampleIntel,
    String? maskedIndicator,
    DateTime? timestamp,
  }) : super._(
         eventType: eventType,
         campaignId: campaignId,
         title: title,
         scamCategory: scamCategory,
         severity: severity,
         reportCount: reportCount,
         isSampleIntel: isSampleIntel,
         maskedIndicator: maskedIndicator,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [RadarEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RadarEvent copyWith({
    String? eventType,
    int? campaignId,
    String? title,
    String? scamCategory,
    String? severity,
    int? reportCount,
    bool? isSampleIntel,
    Object? maskedIndicator = _Undefined,
    DateTime? timestamp,
  }) {
    return RadarEvent(
      eventType: eventType ?? this.eventType,
      campaignId: campaignId ?? this.campaignId,
      title: title ?? this.title,
      scamCategory: scamCategory ?? this.scamCategory,
      severity: severity ?? this.severity,
      reportCount: reportCount ?? this.reportCount,
      isSampleIntel: isSampleIntel ?? this.isSampleIntel,
      maskedIndicator: maskedIndicator is String?
          ? maskedIndicator
          : this.maskedIndicator,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
