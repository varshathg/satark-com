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

abstract class ThreatEntity
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeenAt']),
    );
  }

  static final t = ThreatEntityTable();

  static const db = ThreatEntityRepository._();

  @override
  int? id;

  String entityType;

  String maskedValue;

  String valueHash;

  int campaignId;

  int riskWeight;

  int hitCount;

  DateTime lastSeenAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ThreatEntity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ThreatEntityInclude include() {
    return ThreatEntityInclude._();
  }

  static ThreatEntityIncludeList includeList({
    _is.WhereExpressionBuilder<ThreatEntityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThreatEntityTable>? orderBy,
    _is.OrderByListBuilder<ThreatEntityTable>? orderByList,
    ThreatEntityInclude? include,
  }) {
    return ThreatEntityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ThreatEntity.t),
      orderByList: orderByList?.call(ThreatEntity.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ThreatEntityUpdateTable extends _is.UpdateTable<ThreatEntityTable> {
  ThreatEntityUpdateTable(super.table);

  _is.ColumnValue<String, String> entityType(String value) => _is.ColumnValue(
    table.entityType,
    value,
  );

  _is.ColumnValue<String, String> maskedValue(String value) => _is.ColumnValue(
    table.maskedValue,
    value,
  );

  _is.ColumnValue<String, String> valueHash(String value) => _is.ColumnValue(
    table.valueHash,
    value,
  );

  _is.ColumnValue<int, int> campaignId(int value) => _is.ColumnValue(
    table.campaignId,
    value,
  );

  _is.ColumnValue<int, int> riskWeight(int value) => _is.ColumnValue(
    table.riskWeight,
    value,
  );

  _is.ColumnValue<int, int> hitCount(int value) => _is.ColumnValue(
    table.hitCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastSeenAt(DateTime value) =>
      _is.ColumnValue(
        table.lastSeenAt,
        value,
      );
}

class ThreatEntityTable extends _is.Table<int?> {
  ThreatEntityTable({super.tableRelation}) : super(tableName: 'threat_entity') {
    updateTable = ThreatEntityUpdateTable(this);
    entityType = _is.ColumnString(
      'entityType',
      this,
    );
    maskedValue = _is.ColumnString(
      'maskedValue',
      this,
    );
    valueHash = _is.ColumnString(
      'valueHash',
      this,
    );
    campaignId = _is.ColumnInt(
      'campaignId',
      this,
    );
    riskWeight = _is.ColumnInt(
      'riskWeight',
      this,
      hasDefault: true,
    );
    hitCount = _is.ColumnInt(
      'hitCount',
      this,
      hasDefault: true,
    );
    lastSeenAt = _is.ColumnDateTime(
      'lastSeenAt',
      this,
      hasDefault: true,
    );
  }

  late final ThreatEntityUpdateTable updateTable;

  late final _is.ColumnString entityType;

  late final _is.ColumnString maskedValue;

  late final _is.ColumnString valueHash;

  late final _is.ColumnInt campaignId;

  late final _is.ColumnInt riskWeight;

  late final _is.ColumnInt hitCount;

  late final _is.ColumnDateTime lastSeenAt;

  @override
  List<_is.Column> get columns => [
    id,
    entityType,
    maskedValue,
    valueHash,
    campaignId,
    riskWeight,
    hitCount,
    lastSeenAt,
  ];
}

class ThreatEntityInclude extends _is.IncludeObject {
  ThreatEntityInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ThreatEntity.t;
}

class ThreatEntityIncludeList extends _is.IncludeList {
  ThreatEntityIncludeList._({
    _is.WhereExpressionBuilder<ThreatEntityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ThreatEntity.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ThreatEntity.t;
}

class ThreatEntityRepository {
  const ThreatEntityRepository._();

  /// Returns a list of [ThreatEntity]s matching the given query parameters.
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
  Future<List<ThreatEntity>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThreatEntityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThreatEntityTable>? orderBy,
    _is.OrderByListBuilder<ThreatEntityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ThreatEntity>(
      where: where?.call(ThreatEntity.t),
      orderBy: orderBy?.call(ThreatEntity.t),
      orderByList: orderByList?.call(ThreatEntity.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ThreatEntity]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ThreatEntity.t`.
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
  _ida.Stream<List<ThreatEntity>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThreatEntityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThreatEntityTable>? orderBy,
    _is.OrderByListBuilder<ThreatEntityTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ThreatEntity>(
      where: where?.call(ThreatEntity.t),
      orderBy: orderBy?.call(ThreatEntity.t),
      orderByList: orderByList?.call(ThreatEntity.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ThreatEntity] matching the given query parameters.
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
  Future<ThreatEntity?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThreatEntityTable>? where,
    int? offset,
    _is.OrderByBuilder<ThreatEntityTable>? orderBy,
    _is.OrderByListBuilder<ThreatEntityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ThreatEntity>(
      where: where?.call(ThreatEntity.t),
      orderBy: orderBy?.call(ThreatEntity.t),
      orderByList: orderByList?.call(ThreatEntity.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ThreatEntity] by its [id] or null if no such row exists.
  Future<ThreatEntity?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ThreatEntity>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ThreatEntity]s in the list and returns the inserted rows.
  ///
  /// The returned [ThreatEntity]s will have their `id` fields set.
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
  Future<List<ThreatEntity>> insert(
    _is.DatabaseSession session,
    List<ThreatEntity> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ThreatEntity>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ThreatEntity] and returns the inserted row.
  ///
  /// The returned [ThreatEntity] will have its `id` field set.
  Future<ThreatEntity> insertRow(
    _is.DatabaseSession session,
    ThreatEntity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ThreatEntity>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ThreatEntity]s in the list and returns the resulting rows.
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
  /// The returned [ThreatEntity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThreatEntity>> upsert(
    _is.DatabaseSession session,
    List<ThreatEntity> rows, {
    required _is.ColumnSelections<ThreatEntityTable> conflictColumns,
    _is.ColumnSelections<ThreatEntityTable>? updateColumns,
    _is.WhereExpressionBuilder<ThreatEntityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ThreatEntity>(
      rows,
      conflictColumns: conflictColumns(ThreatEntity.t),
      updateColumns: updateColumns?.call(ThreatEntity.t),
      updateWhere: updateWhere?.call(ThreatEntity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ThreatEntity] and returns the resulting row.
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
  /// The returned [ThreatEntity] will have its `id` field set.
  Future<ThreatEntity?> upsertRow(
    _is.DatabaseSession session,
    ThreatEntity row, {
    required _is.ColumnSelections<ThreatEntityTable> conflictColumns,
    _is.ColumnSelections<ThreatEntityTable>? updateColumns,
    _is.WhereExpressionBuilder<ThreatEntityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ThreatEntity>(
      row,
      conflictColumns: conflictColumns(ThreatEntity.t),
      updateColumns: updateColumns?.call(ThreatEntity.t),
      updateWhere: updateWhere?.call(ThreatEntity.t),
      transaction: transaction,
    );
  }

  /// Updates all [ThreatEntity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThreatEntity>> update(
    _is.DatabaseSession session,
    List<ThreatEntity> rows, {
    _is.ColumnSelections<ThreatEntityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ThreatEntity>(
      rows,
      columns: columns?.call(ThreatEntity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ThreatEntity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ThreatEntity> updateRow(
    _is.DatabaseSession session,
    ThreatEntity row, {
    _is.ColumnSelections<ThreatEntityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ThreatEntity>(
      row,
      columns: columns?.call(ThreatEntity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ThreatEntity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ThreatEntity?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ThreatEntityUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ThreatEntity>(
      id,
      columnValues: columnValues(ThreatEntity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ThreatEntity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThreatEntity>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ThreatEntityUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ThreatEntityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThreatEntityTable>? orderBy,
    _is.OrderByListBuilder<ThreatEntityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ThreatEntity>(
      columnValues: columnValues(ThreatEntity.t.updateTable),
      where: where(ThreatEntity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ThreatEntity.t),
      orderByList: orderByList?.call(ThreatEntity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ThreatEntity]s in the list and returns the deleted rows.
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
  Future<List<ThreatEntity>> delete(
    _is.DatabaseSession session,
    List<ThreatEntity> rows, {
    _is.OrderByBuilder<ThreatEntityTable>? orderBy,
    _is.OrderByListBuilder<ThreatEntityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ThreatEntity>(
      rows,
      orderBy: orderBy?.call(ThreatEntity.t),
      orderByList: orderByList?.call(ThreatEntity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ThreatEntity].
  Future<ThreatEntity> deleteRow(
    _is.DatabaseSession session,
    ThreatEntity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ThreatEntity>(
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
  Future<List<ThreatEntity>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ThreatEntityTable> where,
    _is.OrderByBuilder<ThreatEntityTable>? orderBy,
    _is.OrderByListBuilder<ThreatEntityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ThreatEntity>(
      where: where(ThreatEntity.t),
      orderBy: orderBy?.call(ThreatEntity.t),
      orderByList: orderByList?.call(ThreatEntity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThreatEntityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ThreatEntity>(
      where: where?.call(ThreatEntity.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ThreatEntity] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ThreatEntityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ThreatEntity>(
      where: where(ThreatEntity.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
