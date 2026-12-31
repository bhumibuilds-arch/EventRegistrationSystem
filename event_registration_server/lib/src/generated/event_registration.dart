/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:event_registration_server/src/generated/protocol.dart'
    as _im8rqcfs;
import 'package:serverpod/serverpod.dart' as _is;
import 'event.dart' as _iu57571s;
import 'registration_status.dart' as _infnr7i7;
import 'user_profile.dart' as _ir2mn8w1;

abstract class EventRegistration
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  EventRegistration._({
    this.id,
    required this.eventId,
    this.event,
    required this.participantId,
    this.participant,
    required this.registrationCode,
    required this.status,
    this.notes,
    DateTime? registeredAt,
    this.cancelledAt,
    DateTime? updatedAt,
  }) : registeredAt = registeredAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventRegistration({
    int? id,
    required int eventId,
    _iu57571s.Event? event,
    required int participantId,
    _ir2mn8w1.UserProfile? participant,
    required String registrationCode,
    required _infnr7i7.RegistrationStatus status,
    String? notes,
    DateTime? registeredAt,
    DateTime? cancelledAt,
    DateTime? updatedAt,
  }) = _EventRegistrationImpl;

  factory EventRegistration.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventRegistration(
      id: jsonSerialization['id'] as int?,
      eventId: jsonSerialization['eventId'] as int,
      event: jsonSerialization['event'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_iu57571s.Event>(
              jsonSerialization['event'],
            ),
      participantId: jsonSerialization['participantId'] as int,
      participant: jsonSerialization['participant'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['participant'],
            ),
      registrationCode: jsonSerialization['registrationCode'] as String,
      status: _infnr7i7.RegistrationStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      notes: jsonSerialization['notes'] as String?,
      registeredAt: jsonSerialization['registeredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['registeredAt'],
            ),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventRegistrationTable();

  static const db = EventRegistrationRepository._();

  @override
  int? id;

  int eventId;

  _iu57571s.Event? event;

  int participantId;

  _ir2mn8w1.UserProfile? participant;

  String registrationCode;

  _infnr7i7.RegistrationStatus status;

  String? notes;

  DateTime registeredAt;

  DateTime? cancelledAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EventRegistration]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventRegistration copyWith({
    int? id,
    int? eventId,
    _iu57571s.Event? event = const _UndefinedEventRegistration$event(),
    int? participantId,
    _ir2mn8w1.UserProfile? participant =
        const _UndefinedEventRegistration$participant(),
    String? registrationCode,
    _infnr7i7.RegistrationStatus? status,
    String? notes,
    DateTime? registeredAt,
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventRegistration',
      if (id != null) 'id': id,
      'eventId': eventId,
      if (event != null) 'event': event?.toJson(),
      'participantId': participantId,
      if (participant != null) 'participant': participant?.toJson(),
      'registrationCode': registrationCode,
      'status': status.toJson(),
      if (notes != null) 'notes': notes,
      'registeredAt': registeredAt.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventRegistration',
      if (id != null) 'id': id,
      'eventId': eventId,
      if (event != null) 'event': event?.toJsonForProtocol(),
      'participantId': participantId,
      if (participant != null) 'participant': participant?.toJsonForProtocol(),
      'registrationCode': registrationCode,
      'status': status.toJson(),
      if (notes != null) 'notes': notes,
      'registeredAt': registeredAt.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EventRegistrationInclude include({
    _iu57571s.EventInclude? event,
    _ir2mn8w1.UserProfileInclude? participant,
  }) {
    return EventRegistrationInclude._(
      event: event,
      participant: participant,
    );
  }

  static EventRegistrationIncludeList includeList({
    _is.WhereExpressionBuilder<EventRegistrationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventRegistrationTable>? orderBy,
    _is.OrderByListBuilder<EventRegistrationTable>? orderByList,
    EventRegistrationInclude? include,
  }) {
    return EventRegistrationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventRegistration.t),
      orderByList: orderByList?.call(EventRegistration.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedEventRegistration$event extends _is.UndefinedSentinel
    implements _iu57571s.Event {
  const _UndefinedEventRegistration$event();
}

class _UndefinedEventRegistration$participant extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedEventRegistration$participant();
}

class _EventRegistrationImpl extends EventRegistration {
  _EventRegistrationImpl({
    int? id,
    required int eventId,
    _iu57571s.Event? event,
    required int participantId,
    _ir2mn8w1.UserProfile? participant,
    required String registrationCode,
    required _infnr7i7.RegistrationStatus status,
    String? notes,
    DateTime? registeredAt,
    DateTime? cancelledAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         eventId: eventId,
         event: event,
         participantId: participantId,
         participant: participant,
         registrationCode: registrationCode,
         status: status,
         notes: notes,
         registeredAt: registeredAt,
         cancelledAt: cancelledAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventRegistration]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventRegistration copyWith({
    Object? id = _Undefined,
    int? eventId,
    _iu57571s.Event? event = const _UndefinedEventRegistration$event(),
    int? participantId,
    _ir2mn8w1.UserProfile? participant =
        const _UndefinedEventRegistration$participant(),
    String? registrationCode,
    _infnr7i7.RegistrationStatus? status,
    Object? notes = _Undefined,
    DateTime? registeredAt,
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return EventRegistration(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      event: event is _is.UndefinedSentinel ? this.event?.copyWith() : event,
      participantId: participantId ?? this.participantId,
      participant: participant is _is.UndefinedSentinel
          ? this.participant?.copyWith()
          : participant,
      registrationCode: registrationCode ?? this.registrationCode,
      status: status ?? this.status,
      notes: notes is String? ? notes : this.notes,
      registeredAt: registeredAt ?? this.registeredAt,
      cancelledAt: cancelledAt is _is.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EventRegistrationUpdateTable
    extends _is.UpdateTable<EventRegistrationTable> {
  EventRegistrationUpdateTable(super.table);

  _is.ColumnValue<int, int> eventId(int value) => _is.ColumnValue(
    table.eventId,
    value,
  );

  _is.ColumnValue<int, int> participantId(int value) => _is.ColumnValue(
    table.participantId,
    value,
  );

  _is.ColumnValue<String, String> registrationCode(String value) =>
      _is.ColumnValue(
        table.registrationCode,
        value,
      );

  _is.ColumnValue<_infnr7i7.RegistrationStatus, _infnr7i7.RegistrationStatus>
  status(_infnr7i7.RegistrationStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> registeredAt(DateTime value) =>
      _is.ColumnValue(
        table.registeredAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> cancelledAt(DateTime? value) =>
      _is.ColumnValue(
        table.cancelledAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class EventRegistrationTable extends _is.Table<int?> {
  EventRegistrationTable({super.tableRelation})
    : super(tableName: 'event_registration') {
    updateTable = EventRegistrationUpdateTable(this);
    eventId = _is.ColumnInt(
      'eventId',
      this,
    );
    participantId = _is.ColumnInt(
      'participantId',
      this,
    );
    registrationCode = _is.ColumnString(
      'registrationCode',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    registeredAt = _is.ColumnDateTime(
      'registeredAt',
      this,
      hasDefault: true,
    );
    cancelledAt = _is.ColumnDateTime(
      'cancelledAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final EventRegistrationUpdateTable updateTable;

  late final _is.ColumnInt eventId;

  _iu57571s.EventTable? _event;

  late final _is.ColumnInt participantId;

  _ir2mn8w1.UserProfileTable? _participant;

  late final _is.ColumnString registrationCode;

  late final _is.ColumnEnum<_infnr7i7.RegistrationStatus> status;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime registeredAt;

  late final _is.ColumnDateTime cancelledAt;

  late final _is.ColumnDateTime updatedAt;

  _iu57571s.EventTable get event {
    if (_event != null) return _event!;
    _event = _is.createRelationTable(
      relationFieldName: 'event',
      field: EventRegistration.t.eventId,
      foreignField: _iu57571s.Event.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iu57571s.EventTable(tableRelation: foreignTableRelation),
    );
    return _event!;
  }

  _ir2mn8w1.UserProfileTable get participant {
    if (_participant != null) return _participant!;
    _participant = _is.createRelationTable(
      relationFieldName: 'participant',
      field: EventRegistration.t.participantId,
      foreignField: _ir2mn8w1.UserProfile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ir2mn8w1.UserProfileTable(tableRelation: foreignTableRelation),
    );
    return _participant!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    eventId,
    participantId,
    registrationCode,
    status,
    notes,
    registeredAt,
    cancelledAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'event') {
      return event;
    }
    if (relationField == 'participant') {
      return participant;
    }
    return null;
  }
}

class EventRegistrationInclude extends _is.IncludeObject {
  EventRegistrationInclude._({
    _iu57571s.EventInclude? event,
    _ir2mn8w1.UserProfileInclude? participant,
  }) {
    _event = event;
    _participant = participant;
  }

  _iu57571s.EventInclude? _event;

  _ir2mn8w1.UserProfileInclude? _participant;

  @override
  Map<String, _is.Include?> get includes => {
    'event': _event,
    'participant': _participant,
  };

  @override
  _is.Table<int?> get table => EventRegistration.t;
}

class EventRegistrationIncludeList extends _is.IncludeList {
  EventRegistrationIncludeList._({
    _is.WhereExpressionBuilder<EventRegistrationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventRegistration.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EventRegistration.t;
}

class EventRegistrationRepository {
  const EventRegistrationRepository._();

  final attachRow = const EventRegistrationAttachRowRepository._();

  /// Returns a list of [EventRegistration]s matching the given query parameters.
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
  Future<List<EventRegistration>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventRegistrationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventRegistrationTable>? orderBy,
    _is.OrderByListBuilder<EventRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    EventRegistrationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventRegistration>(
      where: where?.call(EventRegistration.t),
      orderBy: orderBy?.call(EventRegistration.t),
      orderByList: orderByList?.call(EventRegistration.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EventRegistration]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `EventRegistration.t`.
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
  _ida.Stream<List<EventRegistration>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventRegistrationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventRegistrationTable>? orderBy,
    _is.OrderByListBuilder<EventRegistrationTable>? orderByList,
    EventRegistrationInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EventRegistration>(
      where: where?.call(EventRegistration.t),
      orderBy: orderBy?.call(EventRegistration.t),
      orderByList: orderByList?.call(EventRegistration.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EventRegistration] matching the given query parameters.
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
  Future<EventRegistration?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventRegistrationTable>? where,
    int? offset,
    _is.OrderByBuilder<EventRegistrationTable>? orderBy,
    _is.OrderByListBuilder<EventRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    EventRegistrationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventRegistration>(
      where: where?.call(EventRegistration.t),
      orderBy: orderBy?.call(EventRegistration.t),
      orderByList: orderByList?.call(EventRegistration.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventRegistration] by its [id] or null if no such row exists.
  Future<EventRegistration?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    EventRegistrationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventRegistration>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventRegistration]s in the list and returns the inserted rows.
  ///
  /// The returned [EventRegistration]s will have their `id` fields set.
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
  Future<List<EventRegistration>> insert(
    _is.DatabaseSession session,
    List<EventRegistration> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventRegistration>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventRegistration] and returns the inserted row.
  ///
  /// The returned [EventRegistration] will have its `id` field set.
  Future<EventRegistration> insertRow(
    _is.DatabaseSession session,
    EventRegistration row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventRegistration>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventRegistration]s in the list and returns the resulting rows.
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
  /// The returned [EventRegistration]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventRegistration>> upsert(
    _is.DatabaseSession session,
    List<EventRegistration> rows, {
    required _is.ColumnSelections<EventRegistrationTable> conflictColumns,
    _is.ColumnSelections<EventRegistrationTable>? updateColumns,
    _is.WhereExpressionBuilder<EventRegistrationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventRegistration>(
      rows,
      conflictColumns: conflictColumns(EventRegistration.t),
      updateColumns: updateColumns?.call(EventRegistration.t),
      updateWhere: updateWhere?.call(EventRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventRegistration] and returns the resulting row.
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
  /// The returned [EventRegistration] will have its `id` field set.
  Future<EventRegistration?> upsertRow(
    _is.DatabaseSession session,
    EventRegistration row, {
    required _is.ColumnSelections<EventRegistrationTable> conflictColumns,
    _is.ColumnSelections<EventRegistrationTable>? updateColumns,
    _is.WhereExpressionBuilder<EventRegistrationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventRegistration>(
      row,
      conflictColumns: conflictColumns(EventRegistration.t),
      updateColumns: updateColumns?.call(EventRegistration.t),
      updateWhere: updateWhere?.call(EventRegistration.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventRegistration]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventRegistration>> update(
    _is.DatabaseSession session,
    List<EventRegistration> rows, {
    _is.ColumnSelections<EventRegistrationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventRegistration>(
      rows,
      columns: columns?.call(EventRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventRegistration]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventRegistration> updateRow(
    _is.DatabaseSession session,
    EventRegistration row, {
    _is.ColumnSelections<EventRegistrationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventRegistration>(
      row,
      columns: columns?.call(EventRegistration.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventRegistration] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventRegistration?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EventRegistrationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventRegistration>(
      id,
      columnValues: columnValues(EventRegistration.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventRegistration]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventRegistration>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventRegistrationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<EventRegistrationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventRegistrationTable>? orderBy,
    _is.OrderByListBuilder<EventRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventRegistration>(
      columnValues: columnValues(EventRegistration.t.updateTable),
      where: where(EventRegistration.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventRegistration.t),
      orderByList: orderByList?.call(EventRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventRegistration]s in the list and returns the deleted rows.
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
  Future<List<EventRegistration>> delete(
    _is.DatabaseSession session,
    List<EventRegistration> rows, {
    _is.OrderByBuilder<EventRegistrationTable>? orderBy,
    _is.OrderByListBuilder<EventRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventRegistration>(
      rows,
      orderBy: orderBy?.call(EventRegistration.t),
      orderByList: orderByList?.call(EventRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventRegistration].
  Future<EventRegistration> deleteRow(
    _is.DatabaseSession session,
    EventRegistration row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventRegistration>(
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
  Future<List<EventRegistration>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventRegistrationTable> where,
    _is.OrderByBuilder<EventRegistrationTable>? orderBy,
    _is.OrderByListBuilder<EventRegistrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventRegistration>(
      where: where(EventRegistration.t),
      orderBy: orderBy?.call(EventRegistration.t),
      orderByList: orderByList?.call(EventRegistration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventRegistrationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventRegistration>(
      where: where?.call(EventRegistration.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventRegistration] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventRegistrationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventRegistration>(
      where: where(EventRegistration.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventRegistrationAttachRowRepository {
  const EventRegistrationAttachRowRepository._();

  /// Creates a relation between the given [EventRegistration] and [Event]
  /// by setting the [EventRegistration]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    EventRegistration eventRegistration,
    _iu57571s.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (eventRegistration.id == null) {
      throw ArgumentError.notNull('eventRegistration.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $eventRegistration = eventRegistration.copyWith(eventId: event.id);
    await session.db.updateRow<EventRegistration>(
      $eventRegistration,
      columns: [EventRegistration.t.eventId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [EventRegistration] and [UserProfile]
  /// by setting the [EventRegistration]'s foreign key `participantId` to refer to the [UserProfile].
  Future<void> participant(
    _is.DatabaseSession session,
    EventRegistration eventRegistration,
    _ir2mn8w1.UserProfile participant, {
    _is.Transaction? transaction,
  }) async {
    if (eventRegistration.id == null) {
      throw ArgumentError.notNull('eventRegistration.id');
    }
    if (participant.id == null) {
      throw ArgumentError.notNull('participant.id');
    }

    var $eventRegistration = eventRegistration.copyWith(
      participantId: participant.id,
    );
    await session.db.updateRow<EventRegistration>(
      $eventRegistration,
      columns: [EventRegistration.t.participantId],
      transaction: transaction,
    );
  }
}
