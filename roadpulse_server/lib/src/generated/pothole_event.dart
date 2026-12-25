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
import 'pothole_severity.dart' as _iv9xdoe7;
import 'pothole_status.dart' as _i12q5svj;

abstract class PotholeEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PotholeEvent._({
    this.id,
    this.latitude,
    this.longitude,
    required this.peakGForce,
    required this.severity,
    this.speedKmh,
    required this.roadLabel,
    required this.vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    this.journeyId,
    DateTime? createdAt,
    DateTime? lastHitAt,
  }) : status = status ?? _i12q5svj.PotholeStatus.reported,
       hitCount = hitCount ?? 1,
       createdAt = createdAt ?? DateTime.now(),
       lastHitAt = lastHitAt ?? DateTime.now();

  factory PotholeEvent({
    int? id,
    double? latitude,
    double? longitude,
    required double peakGForce,
    required _iv9xdoe7.PotholeSeverity severity,
    double? speedKmh,
    required String roadLabel,
    required String vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    String? journeyId,
    DateTime? createdAt,
    DateTime? lastHitAt,
  }) = _PotholeEventImpl;

  factory PotholeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PotholeEvent(
      id: jsonSerialization['id'] as int?,
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      peakGForce: (jsonSerialization['peakGForce'] as num).toDouble(),
      severity: _iv9xdoe7.PotholeSeverity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      speedKmh: (jsonSerialization['speedKmh'] as num?)?.toDouble(),
      roadLabel: jsonSerialization['roadLabel'] as String,
      vehicleLabel: jsonSerialization['vehicleLabel'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i12q5svj.PotholeStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      hitCount: jsonSerialization['hitCount'] as int?,
      journeyId: jsonSerialization['journeyId'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastHitAt: jsonSerialization['lastHitAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastHitAt']),
    );
  }

  static final t = PotholeEventTable();

  static const db = PotholeEventRepository._();

  @override
  int? id;

  double? latitude;

  double? longitude;

  double peakGForce;

  _iv9xdoe7.PotholeSeverity severity;

  double? speedKmh;

  String roadLabel;

  String vehicleLabel;

  _i12q5svj.PotholeStatus status;

  int hitCount;

  String? journeyId;

  DateTime createdAt;

  DateTime lastHitAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PotholeEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PotholeEvent copyWith({
    int? id,
    double? latitude,
    double? longitude,
    double? peakGForce,
    _iv9xdoe7.PotholeSeverity? severity,
    double? speedKmh,
    String? roadLabel,
    String? vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    String? journeyId,
    DateTime? createdAt,
    DateTime? lastHitAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PotholeEvent',
      if (id != null) 'id': id,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'peakGForce': peakGForce,
      'severity': severity.toJson(),
      if (speedKmh != null) 'speedKmh': speedKmh,
      'roadLabel': roadLabel,
      'vehicleLabel': vehicleLabel,
      'status': status.toJson(),
      'hitCount': hitCount,
      if (journeyId != null) 'journeyId': journeyId,
      'createdAt': createdAt.toJson(),
      'lastHitAt': lastHitAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PotholeEvent',
      if (id != null) 'id': id,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'peakGForce': peakGForce,
      'severity': severity.toJson(),
      if (speedKmh != null) 'speedKmh': speedKmh,
      'roadLabel': roadLabel,
      'vehicleLabel': vehicleLabel,
      'status': status.toJson(),
      'hitCount': hitCount,
      if (journeyId != null) 'journeyId': journeyId,
      'createdAt': createdAt.toJson(),
      'lastHitAt': lastHitAt.toJson(),
    };
  }

  static PotholeEventInclude include() {
    return PotholeEventInclude._();
  }

  static PotholeEventIncludeList includeList({
    _is.WhereExpressionBuilder<PotholeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PotholeEventTable>? orderBy,
    _is.OrderByListBuilder<PotholeEventTable>? orderByList,
    PotholeEventInclude? include,
  }) {
    return PotholeEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PotholeEvent.t),
      orderByList: orderByList?.call(PotholeEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PotholeEventImpl extends PotholeEvent {
  _PotholeEventImpl({
    int? id,
    double? latitude,
    double? longitude,
    required double peakGForce,
    required _iv9xdoe7.PotholeSeverity severity,
    double? speedKmh,
    required String roadLabel,
    required String vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    String? journeyId,
    DateTime? createdAt,
    DateTime? lastHitAt,
  }) : super._(
         id: id,
         latitude: latitude,
         longitude: longitude,
         peakGForce: peakGForce,
         severity: severity,
         speedKmh: speedKmh,
         roadLabel: roadLabel,
         vehicleLabel: vehicleLabel,
         status: status,
         hitCount: hitCount,
         journeyId: journeyId,
         createdAt: createdAt,
         lastHitAt: lastHitAt,
       );

  /// Returns a shallow copy of this [PotholeEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PotholeEvent copyWith({
    Object? id = _Undefined,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    double? peakGForce,
    _iv9xdoe7.PotholeSeverity? severity,
    Object? speedKmh = _Undefined,
    String? roadLabel,
    String? vehicleLabel,
    _i12q5svj.PotholeStatus? status,
    int? hitCount,
    Object? journeyId = _Undefined,
    DateTime? createdAt,
    DateTime? lastHitAt,
  }) {
    return PotholeEvent(
      id: id is int? ? id : this.id,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      peakGForce: peakGForce ?? this.peakGForce,
      severity: severity ?? this.severity,
      speedKmh: speedKmh is double? ? speedKmh : this.speedKmh,
      roadLabel: roadLabel ?? this.roadLabel,
      vehicleLabel: vehicleLabel ?? this.vehicleLabel,
      status: status ?? this.status,
      hitCount: hitCount ?? this.hitCount,
      journeyId: journeyId is String? ? journeyId : this.journeyId,
      createdAt: createdAt ?? this.createdAt,
      lastHitAt: lastHitAt ?? this.lastHitAt,
    );
  }
}

class PotholeEventUpdateTable extends _is.UpdateTable<PotholeEventTable> {
  PotholeEventUpdateTable(super.table);

  _is.ColumnValue<double, double> latitude(double? value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double? value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<double, double> peakGForce(double value) => _is.ColumnValue(
    table.peakGForce,
    value,
  );

  _is.ColumnValue<_iv9xdoe7.PotholeSeverity, _iv9xdoe7.PotholeSeverity>
  severity(_iv9xdoe7.PotholeSeverity value) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<double, double> speedKmh(double? value) => _is.ColumnValue(
    table.speedKmh,
    value,
  );

  _is.ColumnValue<String, String> roadLabel(String value) => _is.ColumnValue(
    table.roadLabel,
    value,
  );

  _is.ColumnValue<String, String> vehicleLabel(String value) => _is.ColumnValue(
    table.vehicleLabel,
    value,
  );

  _is.ColumnValue<_i12q5svj.PotholeStatus, _i12q5svj.PotholeStatus> status(
    _i12q5svj.PotholeStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> hitCount(int value) => _is.ColumnValue(
    table.hitCount,
    value,
  );

  _is.ColumnValue<String, String> journeyId(String? value) => _is.ColumnValue(
    table.journeyId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastHitAt(DateTime value) =>
      _is.ColumnValue(
        table.lastHitAt,
        value,
      );
}

class PotholeEventTable extends _is.Table<int?> {
  PotholeEventTable({super.tableRelation}) : super(tableName: 'pothole_event') {
    updateTable = PotholeEventUpdateTable(this);
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    peakGForce = _is.ColumnDouble(
      'peakGForce',
      this,
    );
    severity = _is.ColumnEnum(
      'severity',
      this,
      _is.EnumSerialization.byName,
    );
    speedKmh = _is.ColumnDouble(
      'speedKmh',
      this,
    );
    roadLabel = _is.ColumnString(
      'roadLabel',
      this,
    );
    vehicleLabel = _is.ColumnString(
      'vehicleLabel',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    hitCount = _is.ColumnInt(
      'hitCount',
      this,
      hasDefault: true,
    );
    journeyId = _is.ColumnString(
      'journeyId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    lastHitAt = _is.ColumnDateTime(
      'lastHitAt',
      this,
      hasDefault: true,
    );
  }

  late final PotholeEventUpdateTable updateTable;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDouble peakGForce;

  late final _is.ColumnEnum<_iv9xdoe7.PotholeSeverity> severity;

  late final _is.ColumnDouble speedKmh;

  late final _is.ColumnString roadLabel;

  late final _is.ColumnString vehicleLabel;

  late final _is.ColumnEnum<_i12q5svj.PotholeStatus> status;

  late final _is.ColumnInt hitCount;

  late final _is.ColumnString journeyId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime lastHitAt;

  @override
  List<_is.Column> get columns => [
    id,
    latitude,
    longitude,
    peakGForce,
    severity,
    speedKmh,
    roadLabel,
    vehicleLabel,
    status,
    hitCount,
    journeyId,
    createdAt,
    lastHitAt,
  ];
}

class PotholeEventInclude extends _is.IncludeObject {
  PotholeEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PotholeEvent.t;
}

class PotholeEventIncludeList extends _is.IncludeList {
  PotholeEventIncludeList._({
    _is.WhereExpressionBuilder<PotholeEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PotholeEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PotholeEvent.t;
}

class PotholeEventRepository {
  const PotholeEventRepository._();

  /// Returns a list of [PotholeEvent]s matching the given query parameters.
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
  Future<List<PotholeEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PotholeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PotholeEventTable>? orderBy,
    _is.OrderByListBuilder<PotholeEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PotholeEvent>(
      where: where?.call(PotholeEvent.t),
      orderBy: orderBy?.call(PotholeEvent.t),
      orderByList: orderByList?.call(PotholeEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PotholeEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PotholeEvent.t`.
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
  _ida.Stream<List<PotholeEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PotholeEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PotholeEventTable>? orderBy,
    _is.OrderByListBuilder<PotholeEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PotholeEvent>(
      where: where?.call(PotholeEvent.t),
      orderBy: orderBy?.call(PotholeEvent.t),
      orderByList: orderByList?.call(PotholeEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PotholeEvent] matching the given query parameters.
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
  Future<PotholeEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PotholeEventTable>? where,
    int? offset,
    _is.OrderByBuilder<PotholeEventTable>? orderBy,
    _is.OrderByListBuilder<PotholeEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PotholeEvent>(
      where: where?.call(PotholeEvent.t),
      orderBy: orderBy?.call(PotholeEvent.t),
      orderByList: orderByList?.call(PotholeEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PotholeEvent] by its [id] or null if no such row exists.
  Future<PotholeEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PotholeEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PotholeEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [PotholeEvent]s will have their `id` fields set.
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
  Future<List<PotholeEvent>> insert(
    _is.DatabaseSession session,
    List<PotholeEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PotholeEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PotholeEvent] and returns the inserted row.
  ///
  /// The returned [PotholeEvent] will have its `id` field set.
  Future<PotholeEvent> insertRow(
    _is.DatabaseSession session,
    PotholeEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PotholeEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PotholeEvent]s in the list and returns the resulting rows.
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
  /// The returned [PotholeEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PotholeEvent>> upsert(
    _is.DatabaseSession session,
    List<PotholeEvent> rows, {
    required _is.ColumnSelections<PotholeEventTable> conflictColumns,
    _is.ColumnSelections<PotholeEventTable>? updateColumns,
    _is.WhereExpressionBuilder<PotholeEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PotholeEvent>(
      rows,
      conflictColumns: conflictColumns(PotholeEvent.t),
      updateColumns: updateColumns?.call(PotholeEvent.t),
      updateWhere: updateWhere?.call(PotholeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PotholeEvent] and returns the resulting row.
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
  /// The returned [PotholeEvent] will have its `id` field set.
  Future<PotholeEvent?> upsertRow(
    _is.DatabaseSession session,
    PotholeEvent row, {
    required _is.ColumnSelections<PotholeEventTable> conflictColumns,
    _is.ColumnSelections<PotholeEventTable>? updateColumns,
    _is.WhereExpressionBuilder<PotholeEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PotholeEvent>(
      row,
      conflictColumns: conflictColumns(PotholeEvent.t),
      updateColumns: updateColumns?.call(PotholeEvent.t),
      updateWhere: updateWhere?.call(PotholeEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [PotholeEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PotholeEvent>> update(
    _is.DatabaseSession session,
    List<PotholeEvent> rows, {
    _is.ColumnSelections<PotholeEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PotholeEvent>(
      rows,
      columns: columns?.call(PotholeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PotholeEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PotholeEvent> updateRow(
    _is.DatabaseSession session,
    PotholeEvent row, {
    _is.ColumnSelections<PotholeEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PotholeEvent>(
      row,
      columns: columns?.call(PotholeEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PotholeEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PotholeEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PotholeEventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PotholeEvent>(
      id,
      columnValues: columnValues(PotholeEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PotholeEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PotholeEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PotholeEventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PotholeEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PotholeEventTable>? orderBy,
    _is.OrderByListBuilder<PotholeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PotholeEvent>(
      columnValues: columnValues(PotholeEvent.t.updateTable),
      where: where(PotholeEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PotholeEvent.t),
      orderByList: orderByList?.call(PotholeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PotholeEvent]s in the list and returns the deleted rows.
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
  Future<List<PotholeEvent>> delete(
    _is.DatabaseSession session,
    List<PotholeEvent> rows, {
    _is.OrderByBuilder<PotholeEventTable>? orderBy,
    _is.OrderByListBuilder<PotholeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PotholeEvent>(
      rows,
      orderBy: orderBy?.call(PotholeEvent.t),
      orderByList: orderByList?.call(PotholeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PotholeEvent].
  Future<PotholeEvent> deleteRow(
    _is.DatabaseSession session,
    PotholeEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PotholeEvent>(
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
  Future<List<PotholeEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PotholeEventTable> where,
    _is.OrderByBuilder<PotholeEventTable>? orderBy,
    _is.OrderByListBuilder<PotholeEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PotholeEvent>(
      where: where(PotholeEvent.t),
      orderBy: orderBy?.call(PotholeEvent.t),
      orderByList: orderByList?.call(PotholeEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PotholeEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PotholeEvent>(
      where: where?.call(PotholeEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PotholeEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PotholeEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PotholeEvent>(
      where: where(PotholeEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
