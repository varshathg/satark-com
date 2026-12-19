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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class ScamScan
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['degradedMode']),
      processingMs: jsonSerialization['processingMs'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ScamScanTable();

  static const db = ScamScanRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ScamScan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ScamScanInclude include() {
    return ScamScanInclude._();
  }

  static ScamScanIncludeList includeList({
    _is.WhereExpressionBuilder<ScamScanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamScanTable>? orderBy,
    _is.OrderByListBuilder<ScamScanTable>? orderByList,
    ScamScanInclude? include,
  }) {
    return ScamScanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScamScan.t),
      orderByList: orderByList?.call(ScamScan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ScamScanUpdateTable extends _is.UpdateTable<ScamScanTable> {
  ScamScanUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String? value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> channel(String value) => _is.ColumnValue(
    table.channel,
    value,
  );

  _is.ColumnValue<String, String> inputType(String value) => _is.ColumnValue(
    table.inputType,
    value,
  );

  _is.ColumnValue<String, String> sanitizedPreview(String value) =>
      _is.ColumnValue(
        table.sanitizedPreview,
        value,
      );

  _is.ColumnValue<String, String> rawTextHash(String value) => _is.ColumnValue(
    table.rawTextHash,
    value,
  );

  _is.ColumnValue<int, int> riskScore(int value) => _is.ColumnValue(
    table.riskScore,
    value,
  );

  _is.ColumnValue<String, String> riskLevel(String value) => _is.ColumnValue(
    table.riskLevel,
    value,
  );

  _is.ColumnValue<String, String> scamCategory(String value) => _is.ColumnValue(
    table.scamCategory,
    value,
  );

  _is.ColumnValue<int, int> killChainStage(int value) => _is.ColumnValue(
    table.killChainStage,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<double, double> confidence(double value) => _is.ColumnValue(
    table.confidence,
    value,
  );

  _is.ColumnValue<String, String> tacticsJson(String value) => _is.ColumnValue(
    table.tacticsJson,
    value,
  );

  _is.ColumnValue<String, String> evidenceJson(String value) => _is.ColumnValue(
    table.evidenceJson,
    value,
  );

  _is.ColumnValue<String, String> layerScoresJson(String value) =>
      _is.ColumnValue(
        table.layerScoresJson,
        value,
      );

  _is.ColumnValue<String, String> actionsJson(String value) => _is.ColumnValue(
    table.actionsJson,
    value,
  );

  _is.ColumnValue<int, int> matchedCampaignId(int? value) => _is.ColumnValue(
    table.matchedCampaignId,
    value,
  );

  _is.ColumnValue<bool, bool> degradedMode(bool value) => _is.ColumnValue(
    table.degradedMode,
    value,
  );

  _is.ColumnValue<int, int> processingMs(int value) => _is.ColumnValue(
    table.processingMs,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ScamScanTable extends _is.Table<int?> {
  ScamScanTable({super.tableRelation}) : super(tableName: 'scam_scan') {
    updateTable = ScamScanUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    channel = _is.ColumnString(
      'channel',
      this,
    );
    inputType = _is.ColumnString(
      'inputType',
      this,
    );
    sanitizedPreview = _is.ColumnString(
      'sanitizedPreview',
      this,
    );
    rawTextHash = _is.ColumnString(
      'rawTextHash',
      this,
    );
    riskScore = _is.ColumnInt(
      'riskScore',
      this,
    );
    riskLevel = _is.ColumnString(
      'riskLevel',
      this,
    );
    scamCategory = _is.ColumnString(
      'scamCategory',
      this,
    );
    killChainStage = _is.ColumnInt(
      'killChainStage',
      this,
      hasDefault: true,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    confidence = _is.ColumnDouble(
      'confidence',
      this,
      hasDefault: true,
    );
    tacticsJson = _is.ColumnString(
      'tacticsJson',
      this,
      hasDefault: true,
    );
    evidenceJson = _is.ColumnString(
      'evidenceJson',
      this,
      hasDefault: true,
    );
    layerScoresJson = _is.ColumnString(
      'layerScoresJson',
      this,
      hasDefault: true,
    );
    actionsJson = _is.ColumnString(
      'actionsJson',
      this,
      hasDefault: true,
    );
    matchedCampaignId = _is.ColumnInt(
      'matchedCampaignId',
      this,
    );
    degradedMode = _is.ColumnBool(
      'degradedMode',
      this,
      hasDefault: true,
    );
    processingMs = _is.ColumnInt(
      'processingMs',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ScamScanUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnString channel;

  late final _is.ColumnString inputType;

  late final _is.ColumnString sanitizedPreview;

  late final _is.ColumnString rawTextHash;

  late final _is.ColumnInt riskScore;

  late final _is.ColumnString riskLevel;

  late final _is.ColumnString scamCategory;

  late final _is.ColumnInt killChainStage;

  late final _is.ColumnString summary;

  late final _is.ColumnDouble confidence;

  late final _is.ColumnString tacticsJson;

  late final _is.ColumnString evidenceJson;

  late final _is.ColumnString layerScoresJson;

  late final _is.ColumnString actionsJson;

  late final _is.ColumnInt matchedCampaignId;

  late final _is.ColumnBool degradedMode;

  late final _is.ColumnInt processingMs;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    channel,
    inputType,
    sanitizedPreview,
    rawTextHash,
    riskScore,
    riskLevel,
    scamCategory,
    killChainStage,
    summary,
    confidence,
    tacticsJson,
    evidenceJson,
    layerScoresJson,
    actionsJson,
    matchedCampaignId,
    degradedMode,
    processingMs,
    createdAt,
  ];
}

class ScamScanInclude extends _is.IncludeObject {
  ScamScanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ScamScan.t;
}

class ScamScanIncludeList extends _is.IncludeList {
  ScamScanIncludeList._({
    _is.WhereExpressionBuilder<ScamScanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ScamScan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ScamScan.t;
}

class ScamScanRepository {
  const ScamScanRepository._();

  /// Returns a list of [ScamScan]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ScamScan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamScanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamScanTable>? orderBy,
    _is.OrderByListBuilder<ScamScanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ScamScan>(
      where: where?.call(ScamScan.t),
      orderBy: orderBy?.call(ScamScan.t),
      orderByList: orderByList?.call(ScamScan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ScamScan]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ScamScan.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ScamScan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamScanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamScanTable>? orderBy,
    _is.OrderByListBuilder<ScamScanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ScamScan>(
      where: where?.call(ScamScan.t),
      orderBy: orderBy?.call(ScamScan.t),
      orderByList: orderByList?.call(ScamScan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ScamScan] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ScamScan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamScanTable>? where,
    int? offset,
    _is.OrderByBuilder<ScamScanTable>? orderBy,
    _is.OrderByListBuilder<ScamScanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ScamScan>(
      where: where?.call(ScamScan.t),
      orderBy: orderBy?.call(ScamScan.t),
      orderByList: orderByList?.call(ScamScan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ScamScan] by its [id] or null if no such row exists.
  Future<ScamScan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ScamScan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ScamScan]s in the list and returns the inserted rows.
  ///
  /// The returned [ScamScan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScan>> insert(
    _is.DatabaseSession session,
    List<ScamScan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ScamScan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ScamScan] and returns the inserted row.
  ///
  /// The returned [ScamScan] will have its `id` field set.
  Future<ScamScan> insertRow(
    _is.DatabaseSession session,
    ScamScan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ScamScan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ScamScan]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ScamScan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScan>> upsert(
    _is.DatabaseSession session,
    List<ScamScan> rows, {
    required _is.ColumnSelections<ScamScanTable> conflictColumns,
    _is.ColumnSelections<ScamScanTable>? updateColumns,
    _is.WhereExpressionBuilder<ScamScanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ScamScan>(
      rows,
      conflictColumns: conflictColumns(ScamScan.t),
      updateColumns: updateColumns?.call(ScamScan.t),
      updateWhere: updateWhere?.call(ScamScan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ScamScan] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ScamScan] will have its `id` field set.
  Future<ScamScan?> upsertRow(
    _is.DatabaseSession session,
    ScamScan row, {
    required _is.ColumnSelections<ScamScanTable> conflictColumns,
    _is.ColumnSelections<ScamScanTable>? updateColumns,
    _is.WhereExpressionBuilder<ScamScanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ScamScan>(
      row,
      conflictColumns: conflictColumns(ScamScan.t),
      updateColumns: updateColumns?.call(ScamScan.t),
      updateWhere: updateWhere?.call(ScamScan.t),
      transaction: transaction,
    );
  }

  /// Updates all [ScamScan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScan>> update(
    _is.DatabaseSession session,
    List<ScamScan> rows, {
    _is.ColumnSelections<ScamScanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ScamScan>(
      rows,
      columns: columns?.call(ScamScan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ScamScan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ScamScan> updateRow(
    _is.DatabaseSession session,
    ScamScan row, {
    _is.ColumnSelections<ScamScanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ScamScan>(
      row,
      columns: columns?.call(ScamScan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ScamScan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ScamScan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ScamScanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ScamScan>(
      id,
      columnValues: columnValues(ScamScan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ScamScan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ScamScanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ScamScanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScamScanTable>? orderBy,
    _is.OrderByListBuilder<ScamScanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ScamScan>(
      columnValues: columnValues(ScamScan.t.updateTable),
      where: where(ScamScan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScamScan.t),
      orderByList: orderByList?.call(ScamScan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ScamScan]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScan>> delete(
    _is.DatabaseSession session,
    List<ScamScan> rows, {
    _is.OrderByBuilder<ScamScanTable>? orderBy,
    _is.OrderByListBuilder<ScamScanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ScamScan>(
      rows,
      orderBy: orderBy?.call(ScamScan.t),
      orderByList: orderByList?.call(ScamScan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ScamScan].
  Future<ScamScan> deleteRow(
    _is.DatabaseSession session,
    ScamScan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ScamScan>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScamScan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ScamScanTable> where,
    _is.OrderByBuilder<ScamScanTable>? orderBy,
    _is.OrderByListBuilder<ScamScanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ScamScan>(
      where: where(ScamScan.t),
      orderBy: orderBy?.call(ScamScan.t),
      orderByList: orderByList?.call(ScamScan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScamScanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ScamScan>(
      where: where?.call(ScamScan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ScamScan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ScamScanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ScamScan>(
      where: where(ScamScan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
