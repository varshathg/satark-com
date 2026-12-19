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

abstract class ScamScan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScamScan._({
    this.id,
    this.userId,
    required this.channel,
    required this.inputType,
    required this.sanitizedPreview,
    required this.rawTextHash,
    required this.riskScore,
    required this.riskLevel,
    required this.scamCategory,
    int? killChainStage,
    required this.summary,
    double? confidence,
    String? tacticsJson,
    String? evidenceJson,
    String? layerScoresJson,
    String? actionsJson,
    this.matchedCampaignId,
    bool? degradedMode,
    int? processingMs,
    DateTime? createdAt,
  }) : killChainStage = killChainStage ?? 0,
       confidence = confidence ?? 0.0,
       tacticsJson = tacticsJson ?? '[]',
       evidenceJson = evidenceJson ?? '[]',
       layerScoresJson = layerScoresJson ?? '{}',
       actionsJson = actionsJson ?? '[]',
       degradedMode = degradedMode ?? false,
       processingMs = processingMs ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory ScamScan({
    int? id,
    String? userId,
    required String channel,
    required String inputType,
    required String sanitizedPreview,
    required String rawTextHash,
    required int riskScore,
    required String riskLevel,
    required String scamCategory,
    int? killChainStage,
    required String summary,
    double? confidence,
    String? tacticsJson,
    String? evidenceJson,
    String? layerScoresJson,
    String? actionsJson,
    int? matchedCampaignId,
    bool? degradedMode,
    int? processingMs,
    DateTime? createdAt,
  }) = _ScamScanImpl;

  factory ScamScan.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScamScan(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String?,
      channel: jsonSerialization['channel'] as String,
      inputType: jsonSerialization['inputType'] as String,
      sanitizedPreview: jsonSerialization['sanitizedPreview'] as String,
      rawTextHash: jsonSerialization['rawTextHash'] as String,
      riskScore: jsonSerialization['riskScore'] as int,
      riskLevel: jsonSerialization['riskLevel'] as String,
      scamCategory: jsonSerialization['scamCategory'] as String,
      killChainStage: jsonSerialization['killChainStage'] as int?,
      summary: jsonSerialization['summary'] as String,
      confidence: (jsonSerialization['confidence'] as num?)?.toDouble(),
      tacticsJson: jsonSerialization['tacticsJson'] as String?,
      evidenceJson: jsonSerialization['evidenceJson'] as String?,
      layerScoresJson: jsonSerialization['layerScoresJson'] as String?,
      actionsJson: jsonSerialization['actionsJson'] as String?,
      matchedCampaignId: jsonSerialization['matchedCampaignId'] as int?,
      degradedMode: jsonSerialization['degradedMode'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['degradedMode']),
      processingMs: jsonSerialization['processingMs'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String? userId;

  String channel;

  String inputType;

  String sanitizedPreview;

  String rawTextHash;

  int riskScore;

  String riskLevel;

  String scamCategory;

  int killChainStage;

  String summary;

  double confidence;

  String tacticsJson;

  String evidenceJson;

  String layerScoresJson;

  String actionsJson;

  int? matchedCampaignId;

  bool degradedMode;

  int processingMs;

  DateTime createdAt;

  /// Returns a shallow copy of this [ScamScan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScamScan copyWith({
    int? id,
    String? userId,
    String? channel,
    String? inputType,
    String? sanitizedPreview,
    String? rawTextHash,
    int? riskScore,
    String? riskLevel,
    String? scamCategory,
    int? killChainStage,
    String? summary,
    double? confidence,
    String? tacticsJson,
    String? evidenceJson,
    String? layerScoresJson,
    String? actionsJson,
    int? matchedCampaignId,
    bool? degradedMode,
    int? processingMs,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScamScan',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'channel': channel,
      'inputType': inputType,
      'sanitizedPreview': sanitizedPreview,
      'rawTextHash': rawTextHash,
      'riskScore': riskScore,
      'riskLevel': riskLevel,
      'scamCategory': scamCategory,
      'killChainStage': killChainStage,
      'summary': summary,
      'confidence': confidence,
      'tacticsJson': tacticsJson,
      'evidenceJson': evidenceJson,
      'layerScoresJson': layerScoresJson,
      'actionsJson': actionsJson,
      if (matchedCampaignId != null) 'matchedCampaignId': matchedCampaignId,
      'degradedMode': degradedMode,
      'processingMs': processingMs,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScamScan',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'channel': channel,
      'inputType': inputType,
      'sanitizedPreview': sanitizedPreview,
      'rawTextHash': rawTextHash,
      'riskScore': riskScore,
      'riskLevel': riskLevel,
      'scamCategory': scamCategory,
      'killChainStage': killChainStage,
      'summary': summary,
      'confidence': confidence,
      'tacticsJson': tacticsJson,
      'evidenceJson': evidenceJson,
      'layerScoresJson': layerScoresJson,
      'actionsJson': actionsJson,
      if (matchedCampaignId != null) 'matchedCampaignId': matchedCampaignId,
      'degradedMode': degradedMode,
      'processingMs': processingMs,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScamScanImpl extends ScamScan {
  _ScamScanImpl({
    int? id,
    String? userId,
    required String channel,
    required String inputType,
    required String sanitizedPreview,
    required String rawTextHash,
    required int riskScore,
    required String riskLevel,
    required String scamCategory,
    int? killChainStage,
    required String summary,
    double? confidence,
    String? tacticsJson,
    String? evidenceJson,
    String? layerScoresJson,
    String? actionsJson,
    int? matchedCampaignId,
    bool? degradedMode,
    int? processingMs,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         channel: channel,
         inputType: inputType,
         sanitizedPreview: sanitizedPreview,
         rawTextHash: rawTextHash,
         riskScore: riskScore,
         riskLevel: riskLevel,
         scamCategory: scamCategory,
         killChainStage: killChainStage,
         summary: summary,
         confidence: confidence,
         tacticsJson: tacticsJson,
         evidenceJson: evidenceJson,
         layerScoresJson: layerScoresJson,
         actionsJson: actionsJson,
         matchedCampaignId: matchedCampaignId,
         degradedMode: degradedMode,
         processingMs: processingMs,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ScamScan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScamScan copyWith({
    Object? id = _Undefined,
    Object? userId = _Undefined,
    String? channel,
    String? inputType,
    String? sanitizedPreview,
    String? rawTextHash,
    int? riskScore,
    String? riskLevel,
    String? scamCategory,
    int? killChainStage,
    String? summary,
    double? confidence,
    String? tacticsJson,
    String? evidenceJson,
    String? layerScoresJson,
    String? actionsJson,
    Object? matchedCampaignId = _Undefined,
    bool? degradedMode,
    int? processingMs,
    DateTime? createdAt,
  }) {
    return ScamScan(
      id: id is int? ? id : this.id,
      userId: userId is String? ? userId : this.userId,
      channel: channel ?? this.channel,
      inputType: inputType ?? this.inputType,
      sanitizedPreview: sanitizedPreview ?? this.sanitizedPreview,
      rawTextHash: rawTextHash ?? this.rawTextHash,
      riskScore: riskScore ?? this.riskScore,
      riskLevel: riskLevel ?? this.riskLevel,
      scamCategory: scamCategory ?? this.scamCategory,
      killChainStage: killChainStage ?? this.killChainStage,
      summary: summary ?? this.summary,
      confidence: confidence ?? this.confidence,
      tacticsJson: tacticsJson ?? this.tacticsJson,
      evidenceJson: evidenceJson ?? this.evidenceJson,
      layerScoresJson: layerScoresJson ?? this.layerScoresJson,
      actionsJson: actionsJson ?? this.actionsJson,
      matchedCampaignId: matchedCampaignId is int?
          ? matchedCampaignId
          : this.matchedCampaignId,
      degradedMode: degradedMode ?? this.degradedMode,
      processingMs: processingMs ?? this.processingMs,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
