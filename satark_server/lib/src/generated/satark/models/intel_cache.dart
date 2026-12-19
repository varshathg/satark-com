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

abstract class IntelCache
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = IntelCacheTable();

  static const db = IntelCacheRepository._();

  @override
  int? id;

  String cacheKey;

  String provider;

  String payloadJson;

  DateTime expiresAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [IntelCache]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static IntelCacheInclude include() {
    return IntelCacheInclude._();
  }

  static IntelCacheIncludeList includeList({
    _is.WhereExpressionBuilder<IntelCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IntelCacheTable>? orderBy,
    _is.OrderByListBuilder<IntelCacheTable>? orderByList,
    IntelCacheInclude? include,
  }) {
    return IntelCacheIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IntelCache.t),
      orderByList: orderByList?.call(IntelCache.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class IntelCacheUpdateTable extends _is.UpdateTable<IntelCacheTable> {
  IntelCacheUpdateTable(super.table);

  _is.ColumnValue<String, String> cacheKey(String value) => _is.ColumnValue(
    table.cacheKey,
    value,
  );

  _is.ColumnValue<String, String> provider(String value) => _is.ColumnValue(
    table.provider,
    value,
  );

  _is.ColumnValue<String, String> payloadJson(String value) => _is.ColumnValue(
    table.payloadJson,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class IntelCacheTable extends _is.Table<int?> {
  IntelCacheTable({super.tableRelation}) : super(tableName: 'intel_cache') {
    updateTable = IntelCacheUpdateTable(this);
    cacheKey = _is.ColumnString(
      'cacheKey',
      this,
    );
    provider = _is.ColumnString(
      'provider',
      this,
    );
    payloadJson = _is.ColumnString(
      'payloadJson',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final IntelCacheUpdateTable updateTable;

  late final _is.ColumnString cacheKey;

  late final _is.ColumnString provider;

  late final _is.ColumnString payloadJson;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    cacheKey,
    provider,
    payloadJson,
    expiresAt,
    createdAt,
  ];
}

class IntelCacheInclude extends _is.IncludeObject {
  IntelCacheInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => IntelCache.t;
}

class IntelCacheIncludeList extends _is.IncludeList {
  IntelCacheIncludeList._({
    _is.WhereExpressionBuilder<IntelCacheTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(IntelCache.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => IntelCache.t;
}

class IntelCacheRepository {
  const IntelCacheRepository._();

  /// Returns a list of [IntelCache]s matching the given query parameters.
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
  Future<List<IntelCache>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IntelCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IntelCacheTable>? orderBy,
    _is.OrderByListBuilder<IntelCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<IntelCache>(
      where: where?.call(IntelCache.t),
      orderBy: orderBy?.call(IntelCache.t),
      orderByList: orderByList?.call(IntelCache.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [IntelCache]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `IntelCache.t`.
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
  _ida.Stream<List<IntelCache>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IntelCacheTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IntelCacheTable>? orderBy,
    _is.OrderByListBuilder<IntelCacheTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<IntelCache>(
      where: where?.call(IntelCache.t),
      orderBy: orderBy?.call(IntelCache.t),
      orderByList: orderByList?.call(IntelCache.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [IntelCache] matching the given query parameters.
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
  Future<IntelCache?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IntelCacheTable>? where,
    int? offset,
    _is.OrderByBuilder<IntelCacheTable>? orderBy,
    _is.OrderByListBuilder<IntelCacheTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<IntelCache>(
      where: where?.call(IntelCache.t),
      orderBy: orderBy?.call(IntelCache.t),
      orderByList: orderByList?.call(IntelCache.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [IntelCache] by its [id] or null if no such row exists.
  Future<IntelCache?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<IntelCache>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [IntelCache]s in the list and returns the inserted rows.
  ///
  /// The returned [IntelCache]s will have their `id` fields set.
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
  Future<List<IntelCache>> insert(
    _is.DatabaseSession session,
    List<IntelCache> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<IntelCache>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [IntelCache] and returns the inserted row.
  ///
  /// The returned [IntelCache] will have its `id` field set.
  Future<IntelCache> insertRow(
    _is.DatabaseSession session,
    IntelCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<IntelCache>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [IntelCache]s in the list and returns the resulting rows.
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
  /// The returned [IntelCache]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IntelCache>> upsert(
    _is.DatabaseSession session,
    List<IntelCache> rows, {
    required _is.ColumnSelections<IntelCacheTable> conflictColumns,
    _is.ColumnSelections<IntelCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<IntelCacheTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<IntelCache>(
      rows,
      conflictColumns: conflictColumns(IntelCache.t),
      updateColumns: updateColumns?.call(IntelCache.t),
      updateWhere: updateWhere?.call(IntelCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [IntelCache] and returns the resulting row.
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
  /// The returned [IntelCache] will have its `id` field set.
  Future<IntelCache?> upsertRow(
    _is.DatabaseSession session,
    IntelCache row, {
    required _is.ColumnSelections<IntelCacheTable> conflictColumns,
    _is.ColumnSelections<IntelCacheTable>? updateColumns,
    _is.WhereExpressionBuilder<IntelCacheTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<IntelCache>(
      row,
      conflictColumns: conflictColumns(IntelCache.t),
      updateColumns: updateColumns?.call(IntelCache.t),
      updateWhere: updateWhere?.call(IntelCache.t),
      transaction: transaction,
    );
  }

  /// Updates all [IntelCache]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IntelCache>> update(
    _is.DatabaseSession session,
    List<IntelCache> rows, {
    _is.ColumnSelections<IntelCacheTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<IntelCache>(
      rows,
      columns: columns?.call(IntelCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [IntelCache]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<IntelCache> updateRow(
    _is.DatabaseSession session,
    IntelCache row, {
    _is.ColumnSelections<IntelCacheTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<IntelCache>(
      row,
      columns: columns?.call(IntelCache.t),
      transaction: transaction,
    );
  }

  /// Updates a single [IntelCache] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<IntelCache?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<IntelCacheUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<IntelCache>(
      id,
      columnValues: columnValues(IntelCache.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [IntelCache]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IntelCache>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IntelCacheUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<IntelCacheTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IntelCacheTable>? orderBy,
    _is.OrderByListBuilder<IntelCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<IntelCache>(
      columnValues: columnValues(IntelCache.t.updateTable),
      where: where(IntelCache.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IntelCache.t),
      orderByList: orderByList?.call(IntelCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [IntelCache]s in the list and returns the deleted rows.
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
  Future<List<IntelCache>> delete(
    _is.DatabaseSession session,
    List<IntelCache> rows, {
    _is.OrderByBuilder<IntelCacheTable>? orderBy,
    _is.OrderByListBuilder<IntelCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<IntelCache>(
      rows,
      orderBy: orderBy?.call(IntelCache.t),
      orderByList: orderByList?.call(IntelCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [IntelCache].
  Future<IntelCache> deleteRow(
    _is.DatabaseSession session,
    IntelCache row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<IntelCache>(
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
  Future<List<IntelCache>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IntelCacheTable> where,
    _is.OrderByBuilder<IntelCacheTable>? orderBy,
    _is.OrderByListBuilder<IntelCacheTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<IntelCache>(
      where: where(IntelCache.t),
      orderBy: orderBy?.call(IntelCache.t),
      orderByList: orderByList?.call(IntelCache.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IntelCacheTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<IntelCache>(
      where: where?.call(IntelCache.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [IntelCache] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IntelCacheTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<IntelCache>(
      where: where(IntelCache.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
