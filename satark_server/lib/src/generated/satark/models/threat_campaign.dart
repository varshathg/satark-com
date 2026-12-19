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

abstract class ThreatCampaign
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSampleIntel']),
      reportCount: jsonSerialization['reportCount'] as int?,
      firstSeenAt: jsonSerialization['firstSeenAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['firstSeenAt'],
            ),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeenAt']),
    );
  }

  static final t = ThreatCampaignTable();

  static const db = ThreatCampaignRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ThreatCampaign]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ThreatCampaignInclude include() {
    return ThreatCampaignInclude._();
  }

  static ThreatCampaignIncludeList includeList({
    _is.WhereExpressionBuilder<ThreatCampaignTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThreatCampaignTable>? orderBy,
    _is.OrderByListBuilder<ThreatCampaignTable>? orderByList,
    ThreatCampaignInclude? include,
  }) {
    return ThreatCampaignIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ThreatCampaign.t),
      orderByList: orderByList?.call(ThreatCampaign.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ThreatCampaignUpdateTable extends _is.UpdateTable<ThreatCampaignTable> {
  ThreatCampaignUpdateTable(super.table);

  _is.ColumnValue<String, String> fingerprintHash(String value) =>
      _is.ColumnValue(
        table.fingerprintHash,
        value,
      );

  _is.ColumnValue<String, String> scamCategory(String value) => _is.ColumnValue(
    table.scamCategory,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> samplePattern(String value) =>
      _is.ColumnValue(
        table.samplePattern,
        value,
      );

  _is.ColumnValue<String, String> senderPattern(String? value) =>
      _is.ColumnValue(
        table.senderPattern,
        value,
      );

  _is.ColumnValue<String, String> domainPattern(String? value) =>
      _is.ColumnValue(
        table.domainPattern,
        value,
      );

  _is.ColumnValue<String, String> vpaPattern(String? value) => _is.ColumnValue(
    table.vpaPattern,
    value,
  );

  _is.ColumnValue<String, String> severity(String value) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<bool, bool> isSampleIntel(bool value) => _is.ColumnValue(
    table.isSampleIntel,
    value,
  );

  _is.ColumnValue<int, int> reportCount(int value) => _is.ColumnValue(
    table.reportCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> firstSeenAt(DateTime value) =>
      _is.ColumnValue(
        table.firstSeenAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastSeenAt(DateTime value) =>
      _is.ColumnValue(
        table.lastSeenAt,
        value,
      );
}

class ThreatCampaignTable extends _is.Table<int?> {
  ThreatCampaignTable({super.tableRelation})
    : super(tableName: 'threat_campaign') {
    updateTable = ThreatCampaignUpdateTable(this);
    fingerprintHash = _is.ColumnString(
      'fingerprintHash',
      this,
    );
    scamCategory = _is.ColumnString(
      'scamCategory',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    samplePattern = _is.ColumnString(
      'samplePattern',
      this,
    );
    senderPattern = _is.ColumnString(
      'senderPattern',
      this,
    );
    domainPattern = _is.ColumnString(
      'domainPattern',
      this,
    );
    vpaPattern = _is.ColumnString(
      'vpaPattern',
      this,
    );
    severity = _is.ColumnString(
      'severity',
      this,
    );
    isSampleIntel = _is.ColumnBool(
      'isSampleIntel',
      this,
      hasDefault: true,
    );
    reportCount = _is.ColumnInt(
      'reportCount',
      this,
      hasDefault: true,
    );
    firstSeenAt = _is.ColumnDateTime(
      'firstSeenAt',
      this,
      hasDefault: true,
    );
    lastSeenAt = _is.ColumnDateTime(
      'lastSeenAt',
      this,
      hasDefault: true,
    );
  }

  late final ThreatCampaignUpdateTable updateTable;

  late final _is.ColumnString fingerprintHash;

  late final _is.ColumnString scamCategory;

  late final _is.ColumnString title;

  late final _is.ColumnString samplePattern;

  late final _is.ColumnString senderPattern;

  late final _is.ColumnString domainPattern;

  late final _is.ColumnString vpaPattern;

  late final _is.ColumnString severity;

  late final _is.ColumnBool isSampleIntel;

  late final _is.ColumnInt reportCount;

  late final _is.ColumnDateTime firstSeenAt;

  late final _is.ColumnDateTime lastSeenAt;

  @override
  List<_is.Column> get columns => [
    id,
    fingerprintHash,
    scamCategory,
    title,
    samplePattern,
    senderPattern,
    domainPattern,
    vpaPattern,
    severity,
    isSampleIntel,
    reportCount,
    firstSeenAt,
    lastSeenAt,
  ];
}

class ThreatCampaignInclude extends _is.IncludeObject {
  ThreatCampaignInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ThreatCampaign.t;
}

class ThreatCampaignIncludeList extends _is.IncludeList {
  ThreatCampaignIncludeList._({
    _is.WhereExpressionBuilder<ThreatCampaignTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ThreatCampaign.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ThreatCampaign.t;
}

class ThreatCampaignRepository {
  const ThreatCampaignRepository._();

  /// Returns a list of [ThreatCampaign]s matching the given query parameters.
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
  Future<List<ThreatCampaign>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThreatCampaignTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThreatCampaignTable>? orderBy,
    _is.OrderByListBuilder<ThreatCampaignTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ThreatCampaign>(
      where: where?.call(ThreatCampaign.t),
      orderBy: orderBy?.call(ThreatCampaign.t),
      orderByList: orderByList?.call(ThreatCampaign.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ThreatCampaign]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ThreatCampaign.t`.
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
  _ida.Stream<List<ThreatCampaign>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThreatCampaignTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThreatCampaignTable>? orderBy,
    _is.OrderByListBuilder<ThreatCampaignTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ThreatCampaign>(
      where: where?.call(ThreatCampaign.t),
      orderBy: orderBy?.call(ThreatCampaign.t),
      orderByList: orderByList?.call(ThreatCampaign.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ThreatCampaign] matching the given query parameters.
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
  Future<ThreatCampaign?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThreatCampaignTable>? where,
    int? offset,
    _is.OrderByBuilder<ThreatCampaignTable>? orderBy,
    _is.OrderByListBuilder<ThreatCampaignTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ThreatCampaign>(
      where: where?.call(ThreatCampaign.t),
      orderBy: orderBy?.call(ThreatCampaign.t),
      orderByList: orderByList?.call(ThreatCampaign.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ThreatCampaign] by its [id] or null if no such row exists.
  Future<ThreatCampaign?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ThreatCampaign>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ThreatCampaign]s in the list and returns the inserted rows.
  ///
  /// The returned [ThreatCampaign]s will have their `id` fields set.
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
  Future<List<ThreatCampaign>> insert(
    _is.DatabaseSession session,
    List<ThreatCampaign> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ThreatCampaign>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ThreatCampaign] and returns the inserted row.
  ///
  /// The returned [ThreatCampaign] will have its `id` field set.
  Future<ThreatCampaign> insertRow(
    _is.DatabaseSession session,
    ThreatCampaign row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ThreatCampaign>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ThreatCampaign]s in the list and returns the resulting rows.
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
  /// The returned [ThreatCampaign]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThreatCampaign>> upsert(
    _is.DatabaseSession session,
    List<ThreatCampaign> rows, {
    required _is.ColumnSelections<ThreatCampaignTable> conflictColumns,
    _is.ColumnSelections<ThreatCampaignTable>? updateColumns,
    _is.WhereExpressionBuilder<ThreatCampaignTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ThreatCampaign>(
      rows,
      conflictColumns: conflictColumns(ThreatCampaign.t),
      updateColumns: updateColumns?.call(ThreatCampaign.t),
      updateWhere: updateWhere?.call(ThreatCampaign.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ThreatCampaign] and returns the resulting row.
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
  /// The returned [ThreatCampaign] will have its `id` field set.
  Future<ThreatCampaign?> upsertRow(
    _is.DatabaseSession session,
    ThreatCampaign row, {
    required _is.ColumnSelections<ThreatCampaignTable> conflictColumns,
    _is.ColumnSelections<ThreatCampaignTable>? updateColumns,
    _is.WhereExpressionBuilder<ThreatCampaignTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ThreatCampaign>(
      row,
      conflictColumns: conflictColumns(ThreatCampaign.t),
      updateColumns: updateColumns?.call(ThreatCampaign.t),
      updateWhere: updateWhere?.call(ThreatCampaign.t),
      transaction: transaction,
    );
  }

  /// Updates all [ThreatCampaign]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThreatCampaign>> update(
    _is.DatabaseSession session,
    List<ThreatCampaign> rows, {
    _is.ColumnSelections<ThreatCampaignTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ThreatCampaign>(
      rows,
      columns: columns?.call(ThreatCampaign.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ThreatCampaign]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ThreatCampaign> updateRow(
    _is.DatabaseSession session,
    ThreatCampaign row, {
    _is.ColumnSelections<ThreatCampaignTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ThreatCampaign>(
      row,
      columns: columns?.call(ThreatCampaign.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ThreatCampaign] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ThreatCampaign?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ThreatCampaignUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ThreatCampaign>(
      id,
      columnValues: columnValues(ThreatCampaign.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ThreatCampaign]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThreatCampaign>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ThreatCampaignUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ThreatCampaignTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThreatCampaignTable>? orderBy,
    _is.OrderByListBuilder<ThreatCampaignTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ThreatCampaign>(
      columnValues: columnValues(ThreatCampaign.t.updateTable),
      where: where(ThreatCampaign.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ThreatCampaign.t),
      orderByList: orderByList?.call(ThreatCampaign.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ThreatCampaign]s in the list and returns the deleted rows.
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
  Future<List<ThreatCampaign>> delete(
    _is.DatabaseSession session,
    List<ThreatCampaign> rows, {
    _is.OrderByBuilder<ThreatCampaignTable>? orderBy,
    _is.OrderByListBuilder<ThreatCampaignTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ThreatCampaign>(
      rows,
      orderBy: orderBy?.call(ThreatCampaign.t),
      orderByList: orderByList?.call(ThreatCampaign.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ThreatCampaign].
  Future<ThreatCampaign> deleteRow(
    _is.DatabaseSession session,
    ThreatCampaign row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ThreatCampaign>(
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
  Future<List<ThreatCampaign>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ThreatCampaignTable> where,
    _is.OrderByBuilder<ThreatCampaignTable>? orderBy,
    _is.OrderByListBuilder<ThreatCampaignTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ThreatCampaign>(
      where: where(ThreatCampaign.t),
      orderBy: orderBy?.call(ThreatCampaign.t),
      orderByList: orderByList?.call(ThreatCampaign.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThreatCampaignTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ThreatCampaign>(
      where: where?.call(ThreatCampaign.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ThreatCampaign] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ThreatCampaignTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ThreatCampaign>(
      where: where(ThreatCampaign.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
