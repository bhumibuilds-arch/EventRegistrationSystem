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
import 'event_ticket.dart' as _iju0rfeh;
import 'user_profile.dart' as _ir2mn8w1;

abstract class TicketCheckIn
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TicketCheckIn._({
    this.id,
    required this.ticketId,
    this.ticket,
    required this.eventId,
    this.event,
    required this.checkedInById,
    this.checkedInBy,
    DateTime? checkedInAt,
    required this.method,
    this.notes,
  }) : checkedInAt = checkedInAt ?? DateTime.now();

  factory TicketCheckIn({
    int? id,
    required int ticketId,
    _iju0rfeh.EventTicket? ticket,
    required int eventId,
    _iu57571s.Event? event,
    required int checkedInById,
    _ir2mn8w1.UserProfile? checkedInBy,
    DateTime? checkedInAt,
    required String method,
    String? notes,
  }) = _TicketCheckInImpl;

  factory TicketCheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return TicketCheckIn(
      id: jsonSerialization['id'] as int?,
      ticketId: jsonSerialization['ticketId'] as int,
      ticket: jsonSerialization['ticket'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_iju0rfeh.EventTicket>(
              jsonSerialization['ticket'],
            ),
      eventId: jsonSerialization['eventId'] as int,
      event: jsonSerialization['event'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_iu57571s.Event>(
              jsonSerialization['event'],
            ),
      checkedInById: jsonSerialization['checkedInById'] as int,
      checkedInBy: jsonSerialization['checkedInBy'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['checkedInBy'],
            ),
      checkedInAt: jsonSerialization['checkedInAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['checkedInAt'],
            ),
      method: jsonSerialization['method'] as String,
      notes: jsonSerialization['notes'] as String?,
    );
  }

  static final t = TicketCheckInTable();

  static const db = TicketCheckInRepository._();

  @override
  int? id;

  int ticketId;

  _iju0rfeh.EventTicket? ticket;

  int eventId;

  _iu57571s.Event? event;

  int checkedInById;

  _ir2mn8w1.UserProfile? checkedInBy;

  DateTime checkedInAt;

  String method;

  String? notes;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TicketCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TicketCheckIn copyWith({
    int? id,
    int? ticketId,
    _iju0rfeh.EventTicket? ticket = const _UndefinedTicketCheckIn$ticket(),
    int? eventId,
    _iu57571s.Event? event = const _UndefinedTicketCheckIn$event(),
    int? checkedInById,
    _ir2mn8w1.UserProfile? checkedInBy =
        const _UndefinedTicketCheckIn$checkedInBy(),
    DateTime? checkedInAt,
    String? method,
    String? notes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TicketCheckIn',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      if (ticket != null) 'ticket': ticket?.toJson(),
      'eventId': eventId,
      if (event != null) 'event': event?.toJson(),
      'checkedInById': checkedInById,
      if (checkedInBy != null) 'checkedInBy': checkedInBy?.toJson(),
      'checkedInAt': checkedInAt.toJson(),
      'method': method,
      if (notes != null) 'notes': notes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TicketCheckIn',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      if (ticket != null) 'ticket': ticket?.toJsonForProtocol(),
      'eventId': eventId,
      if (event != null) 'event': event?.toJsonForProtocol(),
      'checkedInById': checkedInById,
      if (checkedInBy != null) 'checkedInBy': checkedInBy?.toJsonForProtocol(),
      'checkedInAt': checkedInAt.toJson(),
      'method': method,
      if (notes != null) 'notes': notes,
    };
  }

  static TicketCheckInInclude include({
    _iju0rfeh.EventTicketInclude? ticket,
    _iu57571s.EventInclude? event,
    _ir2mn8w1.UserProfileInclude? checkedInBy,
  }) {
    return TicketCheckInInclude._(
      ticket: ticket,
      event: event,
      checkedInBy: checkedInBy,
    );
  }

  static TicketCheckInIncludeList includeList({
    _is.WhereExpressionBuilder<TicketCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketCheckInTable>? orderBy,
    _is.OrderByListBuilder<TicketCheckInTable>? orderByList,
    TicketCheckInInclude? include,
  }) {
    return TicketCheckInIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TicketCheckIn.t),
      orderByList: orderByList?.call(TicketCheckIn.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTicketCheckIn$ticket extends _is.UndefinedSentinel
    implements _iju0rfeh.EventTicket {
  const _UndefinedTicketCheckIn$ticket();
}

class _UndefinedTicketCheckIn$event extends _is.UndefinedSentinel
    implements _iu57571s.Event {
  const _UndefinedTicketCheckIn$event();
}

class _UndefinedTicketCheckIn$checkedInBy extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedTicketCheckIn$checkedInBy();
}

class _TicketCheckInImpl extends TicketCheckIn {
  _TicketCheckInImpl({
    int? id,
    required int ticketId,
    _iju0rfeh.EventTicket? ticket,
    required int eventId,
    _iu57571s.Event? event,
    required int checkedInById,
    _ir2mn8w1.UserProfile? checkedInBy,
    DateTime? checkedInAt,
    required String method,
    String? notes,
  }) : super._(
         id: id,
         ticketId: ticketId,
         ticket: ticket,
         eventId: eventId,
         event: event,
         checkedInById: checkedInById,
         checkedInBy: checkedInBy,
         checkedInAt: checkedInAt,
         method: method,
         notes: notes,
       );

  /// Returns a shallow copy of this [TicketCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TicketCheckIn copyWith({
    Object? id = _Undefined,
    int? ticketId,
    _iju0rfeh.EventTicket? ticket = const _UndefinedTicketCheckIn$ticket(),
    int? eventId,
    _iu57571s.Event? event = const _UndefinedTicketCheckIn$event(),
    int? checkedInById,
    _ir2mn8w1.UserProfile? checkedInBy =
        const _UndefinedTicketCheckIn$checkedInBy(),
    DateTime? checkedInAt,
    String? method,
    Object? notes = _Undefined,
  }) {
    return TicketCheckIn(
      id: id is int? ? id : this.id,
      ticketId: ticketId ?? this.ticketId,
      ticket: ticket is _is.UndefinedSentinel
          ? this.ticket?.copyWith()
          : ticket,
      eventId: eventId ?? this.eventId,
      event: event is _is.UndefinedSentinel ? this.event?.copyWith() : event,
      checkedInById: checkedInById ?? this.checkedInById,
      checkedInBy: checkedInBy is _is.UndefinedSentinel
          ? this.checkedInBy?.copyWith()
          : checkedInBy,
      checkedInAt: checkedInAt ?? this.checkedInAt,
      method: method ?? this.method,
      notes: notes is String? ? notes : this.notes,
    );
  }
}

class TicketCheckInUpdateTable extends _is.UpdateTable<TicketCheckInTable> {
  TicketCheckInUpdateTable(super.table);

  _is.ColumnValue<int, int> ticketId(int value) => _is.ColumnValue(
    table.ticketId,
    value,
  );

  _is.ColumnValue<int, int> eventId(int value) => _is.ColumnValue(
    table.eventId,
    value,
  );

  _is.ColumnValue<int, int> checkedInById(int value) => _is.ColumnValue(
    table.checkedInById,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> checkedInAt(DateTime value) =>
      _is.ColumnValue(
        table.checkedInAt,
        value,
      );

  _is.ColumnValue<String, String> method(String value) => _is.ColumnValue(
    table.method,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );
}

class TicketCheckInTable extends _is.Table<int?> {
  TicketCheckInTable({super.tableRelation})
    : super(tableName: 'ticket_check_in') {
    updateTable = TicketCheckInUpdateTable(this);
    ticketId = _is.ColumnInt(
      'ticketId',
      this,
    );
    eventId = _is.ColumnInt(
      'eventId',
      this,
    );
    checkedInById = _is.ColumnInt(
      'checkedInById',
      this,
    );
    checkedInAt = _is.ColumnDateTime(
      'checkedInAt',
      this,
      hasDefault: true,
    );
    method = _is.ColumnString(
      'method',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
  }

  late final TicketCheckInUpdateTable updateTable;

  late final _is.ColumnInt ticketId;

  _iju0rfeh.EventTicketTable? _ticket;

  late final _is.ColumnInt eventId;

  _iu57571s.EventTable? _event;

  late final _is.ColumnInt checkedInById;

  _ir2mn8w1.UserProfileTable? _checkedInBy;

  late final _is.ColumnDateTime checkedInAt;

  late final _is.ColumnString method;

  late final _is.ColumnString notes;

  _iju0rfeh.EventTicketTable get ticket {
    if (_ticket != null) return _ticket!;
    _ticket = _is.createRelationTable(
      relationFieldName: 'ticket',
      field: TicketCheckIn.t.ticketId,
      foreignField: _iju0rfeh.EventTicket.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iju0rfeh.EventTicketTable(tableRelation: foreignTableRelation),
    );
    return _ticket!;
  }

  _iu57571s.EventTable get event {
    if (_event != null) return _event!;
    _event = _is.createRelationTable(
      relationFieldName: 'event',
      field: TicketCheckIn.t.eventId,
      foreignField: _iu57571s.Event.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iu57571s.EventTable(tableRelation: foreignTableRelation),
    );
    return _event!;
  }

  _ir2mn8w1.UserProfileTable get checkedInBy {
    if (_checkedInBy != null) return _checkedInBy!;
    _checkedInBy = _is.createRelationTable(
      relationFieldName: 'checkedInBy',
      field: TicketCheckIn.t.checkedInById,
      foreignField: _ir2mn8w1.UserProfile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ir2mn8w1.UserProfileTable(tableRelation: foreignTableRelation),
    );
    return _checkedInBy!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    ticketId,
    eventId,
    checkedInById,
    checkedInAt,
    method,
    notes,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'ticket') {
      return ticket;
    }
    if (relationField == 'event') {
      return event;
    }
    if (relationField == 'checkedInBy') {
      return checkedInBy;
    }
    return null;
  }
}

class TicketCheckInInclude extends _is.IncludeObject {
  TicketCheckInInclude._({
    _iju0rfeh.EventTicketInclude? ticket,
    _iu57571s.EventInclude? event,
    _ir2mn8w1.UserProfileInclude? checkedInBy,
  }) {
    _ticket = ticket;
    _event = event;
    _checkedInBy = checkedInBy;
  }

  _iju0rfeh.EventTicketInclude? _ticket;

  _iu57571s.EventInclude? _event;

  _ir2mn8w1.UserProfileInclude? _checkedInBy;

  @override
  Map<String, _is.Include?> get includes => {
    'ticket': _ticket,
    'event': _event,
    'checkedInBy': _checkedInBy,
  };

  @override
  _is.Table<int?> get table => TicketCheckIn.t;
}

class TicketCheckInIncludeList extends _is.IncludeList {
  TicketCheckInIncludeList._({
    _is.WhereExpressionBuilder<TicketCheckInTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TicketCheckIn.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TicketCheckIn.t;
}

class TicketCheckInRepository {
  const TicketCheckInRepository._();

  final attachRow = const TicketCheckInAttachRowRepository._();

  /// Returns a list of [TicketCheckIn]s matching the given query parameters.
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
  Future<List<TicketCheckIn>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketCheckInTable>? orderBy,
    _is.OrderByListBuilder<TicketCheckInTable>? orderByList,
    _is.Transaction? transaction,
    TicketCheckInInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TicketCheckIn>(
      where: where?.call(TicketCheckIn.t),
      orderBy: orderBy?.call(TicketCheckIn.t),
      orderByList: orderByList?.call(TicketCheckIn.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TicketCheckIn]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TicketCheckIn.t`.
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
  _ida.Stream<List<TicketCheckIn>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketCheckInTable>? orderBy,
    _is.OrderByListBuilder<TicketCheckInTable>? orderByList,
    TicketCheckInInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TicketCheckIn>(
      where: where?.call(TicketCheckIn.t),
      orderBy: orderBy?.call(TicketCheckIn.t),
      orderByList: orderByList?.call(TicketCheckIn.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TicketCheckIn] matching the given query parameters.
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
  Future<TicketCheckIn?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketCheckInTable>? where,
    int? offset,
    _is.OrderByBuilder<TicketCheckInTable>? orderBy,
    _is.OrderByListBuilder<TicketCheckInTable>? orderByList,
    _is.Transaction? transaction,
    TicketCheckInInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TicketCheckIn>(
      where: where?.call(TicketCheckIn.t),
      orderBy: orderBy?.call(TicketCheckIn.t),
      orderByList: orderByList?.call(TicketCheckIn.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TicketCheckIn] by its [id] or null if no such row exists.
  Future<TicketCheckIn?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    TicketCheckInInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TicketCheckIn>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TicketCheckIn]s in the list and returns the inserted rows.
  ///
  /// The returned [TicketCheckIn]s will have their `id` fields set.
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
  Future<List<TicketCheckIn>> insert(
    _is.DatabaseSession session,
    List<TicketCheckIn> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TicketCheckIn>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TicketCheckIn] and returns the inserted row.
  ///
  /// The returned [TicketCheckIn] will have its `id` field set.
  Future<TicketCheckIn> insertRow(
    _is.DatabaseSession session,
    TicketCheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TicketCheckIn>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TicketCheckIn]s in the list and returns the resulting rows.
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
  /// The returned [TicketCheckIn]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TicketCheckIn>> upsert(
    _is.DatabaseSession session,
    List<TicketCheckIn> rows, {
    required _is.ColumnSelections<TicketCheckInTable> conflictColumns,
    _is.ColumnSelections<TicketCheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<TicketCheckInTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TicketCheckIn>(
      rows,
      conflictColumns: conflictColumns(TicketCheckIn.t),
      updateColumns: updateColumns?.call(TicketCheckIn.t),
      updateWhere: updateWhere?.call(TicketCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TicketCheckIn] and returns the resulting row.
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
  /// The returned [TicketCheckIn] will have its `id` field set.
  Future<TicketCheckIn?> upsertRow(
    _is.DatabaseSession session,
    TicketCheckIn row, {
    required _is.ColumnSelections<TicketCheckInTable> conflictColumns,
    _is.ColumnSelections<TicketCheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<TicketCheckInTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TicketCheckIn>(
      row,
      conflictColumns: conflictColumns(TicketCheckIn.t),
      updateColumns: updateColumns?.call(TicketCheckIn.t),
      updateWhere: updateWhere?.call(TicketCheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates all [TicketCheckIn]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TicketCheckIn>> update(
    _is.DatabaseSession session,
    List<TicketCheckIn> rows, {
    _is.ColumnSelections<TicketCheckInTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TicketCheckIn>(
      rows,
      columns: columns?.call(TicketCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TicketCheckIn]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TicketCheckIn> updateRow(
    _is.DatabaseSession session,
    TicketCheckIn row, {
    _is.ColumnSelections<TicketCheckInTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TicketCheckIn>(
      row,
      columns: columns?.call(TicketCheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TicketCheckIn] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TicketCheckIn?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TicketCheckInUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TicketCheckIn>(
      id,
      columnValues: columnValues(TicketCheckIn.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TicketCheckIn]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TicketCheckIn>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TicketCheckInUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TicketCheckInTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketCheckInTable>? orderBy,
    _is.OrderByListBuilder<TicketCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TicketCheckIn>(
      columnValues: columnValues(TicketCheckIn.t.updateTable),
      where: where(TicketCheckIn.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TicketCheckIn.t),
      orderByList: orderByList?.call(TicketCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TicketCheckIn]s in the list and returns the deleted rows.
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
  Future<List<TicketCheckIn>> delete(
    _is.DatabaseSession session,
    List<TicketCheckIn> rows, {
    _is.OrderByBuilder<TicketCheckInTable>? orderBy,
    _is.OrderByListBuilder<TicketCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TicketCheckIn>(
      rows,
      orderBy: orderBy?.call(TicketCheckIn.t),
      orderByList: orderByList?.call(TicketCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TicketCheckIn].
  Future<TicketCheckIn> deleteRow(
    _is.DatabaseSession session,
    TicketCheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TicketCheckIn>(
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
  Future<List<TicketCheckIn>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TicketCheckInTable> where,
    _is.OrderByBuilder<TicketCheckInTable>? orderBy,
    _is.OrderByListBuilder<TicketCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TicketCheckIn>(
      where: where(TicketCheckIn.t),
      orderBy: orderBy?.call(TicketCheckIn.t),
      orderByList: orderByList?.call(TicketCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketCheckInTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TicketCheckIn>(
      where: where?.call(TicketCheckIn.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TicketCheckIn] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TicketCheckInTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TicketCheckIn>(
      where: where(TicketCheckIn.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class TicketCheckInAttachRowRepository {
  const TicketCheckInAttachRowRepository._();

  /// Creates a relation between the given [TicketCheckIn] and [EventTicket]
  /// by setting the [TicketCheckIn]'s foreign key `ticketId` to refer to the [EventTicket].
  Future<void> ticket(
    _is.DatabaseSession session,
    TicketCheckIn ticketCheckIn,
    _iju0rfeh.EventTicket ticket, {
    _is.Transaction? transaction,
  }) async {
    if (ticketCheckIn.id == null) {
      throw ArgumentError.notNull('ticketCheckIn.id');
    }
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticketCheckIn = ticketCheckIn.copyWith(ticketId: ticket.id);
    await session.db.updateRow<TicketCheckIn>(
      $ticketCheckIn,
      columns: [TicketCheckIn.t.ticketId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [TicketCheckIn] and [Event]
  /// by setting the [TicketCheckIn]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    TicketCheckIn ticketCheckIn,
    _iu57571s.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (ticketCheckIn.id == null) {
      throw ArgumentError.notNull('ticketCheckIn.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $ticketCheckIn = ticketCheckIn.copyWith(eventId: event.id);
    await session.db.updateRow<TicketCheckIn>(
      $ticketCheckIn,
      columns: [TicketCheckIn.t.eventId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [TicketCheckIn] and [UserProfile]
  /// by setting the [TicketCheckIn]'s foreign key `checkedInById` to refer to the [UserProfile].
  Future<void> checkedInBy(
    _is.DatabaseSession session,
    TicketCheckIn ticketCheckIn,
    _ir2mn8w1.UserProfile checkedInBy, {
    _is.Transaction? transaction,
  }) async {
    if (ticketCheckIn.id == null) {
      throw ArgumentError.notNull('ticketCheckIn.id');
    }
    if (checkedInBy.id == null) {
      throw ArgumentError.notNull('checkedInBy.id');
    }

    var $ticketCheckIn = ticketCheckIn.copyWith(checkedInById: checkedInBy.id);
    await session.db.updateRow<TicketCheckIn>(
      $ticketCheckIn,
      columns: [TicketCheckIn.t.checkedInById],
      transaction: transaction,
    );
  }
}
