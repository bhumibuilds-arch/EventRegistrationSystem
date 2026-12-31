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
import 'event_registration.dart' as _i27uzliw;
import 'ticket_status.dart' as _i6gr5kxf;
import 'user_profile.dart' as _ir2mn8w1;

abstract class EventTicket
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  EventTicket._({
    this.id,
    required this.registrationId,
    this.registration,
    required this.eventId,
    this.event,
    required this.participantId,
    this.participant,
    required this.ticketCode,
    required this.qrPayload,
    required this.status,
    DateTime? issuedAt,
    this.usedAt,
  }) : issuedAt = issuedAt ?? DateTime.now();

  factory EventTicket({
    int? id,
    required int registrationId,
    _i27uzliw.EventRegistration? registration,
    required int eventId,
    _iu57571s.Event? event,
    required int participantId,
    _ir2mn8w1.UserProfile? participant,
    required String ticketCode,
    required String qrPayload,
    required _i6gr5kxf.TicketStatus status,
    DateTime? issuedAt,
    DateTime? usedAt,
  }) = _EventTicketImpl;

  factory EventTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventTicket(
      id: jsonSerialization['id'] as int?,
      registrationId: jsonSerialization['registrationId'] as int,
      registration: jsonSerialization['registration'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_i27uzliw.EventRegistration>(
              jsonSerialization['registration'],
            ),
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
      ticketCode: jsonSerialization['ticketCode'] as String,
      qrPayload: jsonSerialization['qrPayload'] as String,
      status: _i6gr5kxf.TicketStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      issuedAt: jsonSerialization['issuedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['issuedAt']),
      usedAt: jsonSerialization['usedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['usedAt']),
    );
  }

  static final t = EventTicketTable();

  static const db = EventTicketRepository._();

  @override
  int? id;

  int registrationId;

  _i27uzliw.EventRegistration? registration;

  int eventId;

  _iu57571s.Event? event;

  int participantId;

  _ir2mn8w1.UserProfile? participant;

  String ticketCode;

  String qrPayload;

  _i6gr5kxf.TicketStatus status;

  DateTime issuedAt;

  DateTime? usedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EventTicket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventTicket copyWith({
    int? id,
    int? registrationId,
    _i27uzliw.EventRegistration? registration =
        const _UndefinedEventTicket$registration(),
    int? eventId,
    _iu57571s.Event? event = const _UndefinedEventTicket$event(),
    int? participantId,
    _ir2mn8w1.UserProfile? participant =
        const _UndefinedEventTicket$participant(),
    String? ticketCode,
    String? qrPayload,
    _i6gr5kxf.TicketStatus? status,
    DateTime? issuedAt,
    DateTime? usedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventTicket',
      if (id != null) 'id': id,
      'registrationId': registrationId,
      if (registration != null) 'registration': registration?.toJson(),
      'eventId': eventId,
      if (event != null) 'event': event?.toJson(),
      'participantId': participantId,
      if (participant != null) 'participant': participant?.toJson(),
      'ticketCode': ticketCode,
      'qrPayload': qrPayload,
      'status': status.toJson(),
      'issuedAt': issuedAt.toJson(),
      if (usedAt != null) 'usedAt': usedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventTicket',
      if (id != null) 'id': id,
      'registrationId': registrationId,
      if (registration != null)
        'registration': registration?.toJsonForProtocol(),
      'eventId': eventId,
      if (event != null) 'event': event?.toJsonForProtocol(),
      'participantId': participantId,
      if (participant != null) 'participant': participant?.toJsonForProtocol(),
      'ticketCode': ticketCode,
      'qrPayload': qrPayload,
      'status': status.toJson(),
      'issuedAt': issuedAt.toJson(),
      if (usedAt != null) 'usedAt': usedAt?.toJson(),
    };
  }

  static EventTicketInclude include({
    _i27uzliw.EventRegistrationInclude? registration,
    _iu57571s.EventInclude? event,
    _ir2mn8w1.UserProfileInclude? participant,
  }) {
    return EventTicketInclude._(
      registration: registration,
      event: event,
      participant: participant,
    );
  }

  static EventTicketIncludeList includeList({
    _is.WhereExpressionBuilder<EventTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTicketTable>? orderBy,
    _is.OrderByListBuilder<EventTicketTable>? orderByList,
    EventTicketInclude? include,
  }) {
    return EventTicketIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventTicket.t),
      orderByList: orderByList?.call(EventTicket.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedEventTicket$registration extends _is.UndefinedSentinel
    implements _i27uzliw.EventRegistration {
  const _UndefinedEventTicket$registration();
}

class _UndefinedEventTicket$event extends _is.UndefinedSentinel
    implements _iu57571s.Event {
  const _UndefinedEventTicket$event();
}

class _UndefinedEventTicket$participant extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedEventTicket$participant();
}

class _EventTicketImpl extends EventTicket {
  _EventTicketImpl({
    int? id,
    required int registrationId,
    _i27uzliw.EventRegistration? registration,
    required int eventId,
    _iu57571s.Event? event,
    required int participantId,
    _ir2mn8w1.UserProfile? participant,
    required String ticketCode,
    required String qrPayload,
    required _i6gr5kxf.TicketStatus status,
    DateTime? issuedAt,
    DateTime? usedAt,
  }) : super._(
         id: id,
         registrationId: registrationId,
         registration: registration,
         eventId: eventId,
         event: event,
         participantId: participantId,
         participant: participant,
         ticketCode: ticketCode,
         qrPayload: qrPayload,
         status: status,
         issuedAt: issuedAt,
         usedAt: usedAt,
       );

  /// Returns a shallow copy of this [EventTicket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventTicket copyWith({
    Object? id = _Undefined,
    int? registrationId,
    _i27uzliw.EventRegistration? registration =
        const _UndefinedEventTicket$registration(),
    int? eventId,
    _iu57571s.Event? event = const _UndefinedEventTicket$event(),
    int? participantId,
    _ir2mn8w1.UserProfile? participant =
        const _UndefinedEventTicket$participant(),
    String? ticketCode,
    String? qrPayload,
    _i6gr5kxf.TicketStatus? status,
    DateTime? issuedAt,
    DateTime? usedAt = const _is.$UndefinedDateTime(),
  }) {
    return EventTicket(
      id: id is int? ? id : this.id,
      registrationId: registrationId ?? this.registrationId,
      registration: registration is _is.UndefinedSentinel
          ? this.registration?.copyWith()
          : registration,
      eventId: eventId ?? this.eventId,
      event: event is _is.UndefinedSentinel ? this.event?.copyWith() : event,
      participantId: participantId ?? this.participantId,
      participant: participant is _is.UndefinedSentinel
          ? this.participant?.copyWith()
          : participant,
      ticketCode: ticketCode ?? this.ticketCode,
      qrPayload: qrPayload ?? this.qrPayload,
      status: status ?? this.status,
      issuedAt: issuedAt ?? this.issuedAt,
      usedAt: usedAt is _is.UndefinedSentinel ? this.usedAt : usedAt,
    );
  }
}

class EventTicketUpdateTable extends _is.UpdateTable<EventTicketTable> {
  EventTicketUpdateTable(super.table);

  _is.ColumnValue<int, int> registrationId(int value) => _is.ColumnValue(
    table.registrationId,
    value,
  );

  _is.ColumnValue<int, int> eventId(int value) => _is.ColumnValue(
    table.eventId,
    value,
  );

  _is.ColumnValue<int, int> participantId(int value) => _is.ColumnValue(
    table.participantId,
    value,
  );

  _is.ColumnValue<String, String> ticketCode(String value) => _is.ColumnValue(
    table.ticketCode,
    value,
  );

  _is.ColumnValue<String, String> qrPayload(String value) => _is.ColumnValue(
    table.qrPayload,
    value,
  );

  _is.ColumnValue<_i6gr5kxf.TicketStatus, _i6gr5kxf.TicketStatus> status(
    _i6gr5kxf.TicketStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> issuedAt(DateTime value) =>
      _is.ColumnValue(
        table.issuedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> usedAt(DateTime? value) =>
      _is.ColumnValue(
        table.usedAt,
        value,
      );
}

class EventTicketTable extends _is.Table<int?> {
  EventTicketTable({super.tableRelation}) : super(tableName: 'event_ticket') {
    updateTable = EventTicketUpdateTable(this);
    registrationId = _is.ColumnInt(
      'registrationId',
      this,
    );
    eventId = _is.ColumnInt(
      'eventId',
      this,
    );
    participantId = _is.ColumnInt(
      'participantId',
      this,
    );
    ticketCode = _is.ColumnString(
      'ticketCode',
      this,
    );
    qrPayload = _is.ColumnString(
      'qrPayload',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    issuedAt = _is.ColumnDateTime(
      'issuedAt',
      this,
      hasDefault: true,
    );
    usedAt = _is.ColumnDateTime(
      'usedAt',
      this,
    );
  }

  late final EventTicketUpdateTable updateTable;

  late final _is.ColumnInt registrationId;

  _i27uzliw.EventRegistrationTable? _registration;

  late final _is.ColumnInt eventId;

  _iu57571s.EventTable? _event;

  late final _is.ColumnInt participantId;

  _ir2mn8w1.UserProfileTable? _participant;

  late final _is.ColumnString ticketCode;

  late final _is.ColumnString qrPayload;

  late final _is.ColumnEnum<_i6gr5kxf.TicketStatus> status;

  late final _is.ColumnDateTime issuedAt;

  late final _is.ColumnDateTime usedAt;

  _i27uzliw.EventRegistrationTable get registration {
    if (_registration != null) return _registration!;
    _registration = _is.createRelationTable(
      relationFieldName: 'registration',
      field: EventTicket.t.registrationId,
      foreignField: _i27uzliw.EventRegistration.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i27uzliw.EventRegistrationTable(tableRelation: foreignTableRelation),
    );
    return _registration!;
  }

  _iu57571s.EventTable get event {
    if (_event != null) return _event!;
    _event = _is.createRelationTable(
      relationFieldName: 'event',
      field: EventTicket.t.eventId,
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
      field: EventTicket.t.participantId,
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
    registrationId,
    eventId,
    participantId,
    ticketCode,
    qrPayload,
    status,
    issuedAt,
    usedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'registration') {
      return registration;
    }
    if (relationField == 'event') {
      return event;
    }
    if (relationField == 'participant') {
      return participant;
    }
    return null;
  }
}

class EventTicketInclude extends _is.IncludeObject {
  EventTicketInclude._({
    _i27uzliw.EventRegistrationInclude? registration,
    _iu57571s.EventInclude? event,
    _ir2mn8w1.UserProfileInclude? participant,
  }) {
    _registration = registration;
    _event = event;
    _participant = participant;
  }

  _i27uzliw.EventRegistrationInclude? _registration;

  _iu57571s.EventInclude? _event;

  _ir2mn8w1.UserProfileInclude? _participant;

  @override
  Map<String, _is.Include?> get includes => {
    'registration': _registration,
    'event': _event,
    'participant': _participant,
  };

  @override
  _is.Table<int?> get table => EventTicket.t;
}

class EventTicketIncludeList extends _is.IncludeList {
  EventTicketIncludeList._({
    _is.WhereExpressionBuilder<EventTicketTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventTicket.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EventTicket.t;
}

class EventTicketRepository {
  const EventTicketRepository._();

  final attachRow = const EventTicketAttachRowRepository._();

  /// Returns a list of [EventTicket]s matching the given query parameters.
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
  Future<List<EventTicket>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTicketTable>? orderBy,
    _is.OrderByListBuilder<EventTicketTable>? orderByList,
    _is.Transaction? transaction,
    EventTicketInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventTicket>(
      where: where?.call(EventTicket.t),
      orderBy: orderBy?.call(EventTicket.t),
      orderByList: orderByList?.call(EventTicket.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EventTicket]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `EventTicket.t`.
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
  _ida.Stream<List<EventTicket>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTicketTable>? orderBy,
    _is.OrderByListBuilder<EventTicketTable>? orderByList,
    EventTicketInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EventTicket>(
      where: where?.call(EventTicket.t),
      orderBy: orderBy?.call(EventTicket.t),
      orderByList: orderByList?.call(EventTicket.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EventTicket] matching the given query parameters.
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
  Future<EventTicket?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTicketTable>? where,
    int? offset,
    _is.OrderByBuilder<EventTicketTable>? orderBy,
    _is.OrderByListBuilder<EventTicketTable>? orderByList,
    _is.Transaction? transaction,
    EventTicketInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventTicket>(
      where: where?.call(EventTicket.t),
      orderBy: orderBy?.call(EventTicket.t),
      orderByList: orderByList?.call(EventTicket.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventTicket] by its [id] or null if no such row exists.
  Future<EventTicket?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    EventTicketInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventTicket>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventTicket]s in the list and returns the inserted rows.
  ///
  /// The returned [EventTicket]s will have their `id` fields set.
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
  Future<List<EventTicket>> insert(
    _is.DatabaseSession session,
    List<EventTicket> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventTicket>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventTicket] and returns the inserted row.
  ///
  /// The returned [EventTicket] will have its `id` field set.
  Future<EventTicket> insertRow(
    _is.DatabaseSession session,
    EventTicket row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventTicket>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventTicket]s in the list and returns the resulting rows.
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
  /// The returned [EventTicket]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventTicket>> upsert(
    _is.DatabaseSession session,
    List<EventTicket> rows, {
    required _is.ColumnSelections<EventTicketTable> conflictColumns,
    _is.ColumnSelections<EventTicketTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTicketTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventTicket>(
      rows,
      conflictColumns: conflictColumns(EventTicket.t),
      updateColumns: updateColumns?.call(EventTicket.t),
      updateWhere: updateWhere?.call(EventTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventTicket] and returns the resulting row.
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
  /// The returned [EventTicket] will have its `id` field set.
  Future<EventTicket?> upsertRow(
    _is.DatabaseSession session,
    EventTicket row, {
    required _is.ColumnSelections<EventTicketTable> conflictColumns,
    _is.ColumnSelections<EventTicketTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTicketTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventTicket>(
      row,
      conflictColumns: conflictColumns(EventTicket.t),
      updateColumns: updateColumns?.call(EventTicket.t),
      updateWhere: updateWhere?.call(EventTicket.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventTicket]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventTicket>> update(
    _is.DatabaseSession session,
    List<EventTicket> rows, {
    _is.ColumnSelections<EventTicketTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventTicket>(
      rows,
      columns: columns?.call(EventTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventTicket]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventTicket> updateRow(
    _is.DatabaseSession session,
    EventTicket row, {
    _is.ColumnSelections<EventTicketTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventTicket>(
      row,
      columns: columns?.call(EventTicket.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventTicket] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventTicket?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EventTicketUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventTicket>(
      id,
      columnValues: columnValues(EventTicket.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventTicket]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventTicket>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventTicketUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventTicketTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTicketTable>? orderBy,
    _is.OrderByListBuilder<EventTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventTicket>(
      columnValues: columnValues(EventTicket.t.updateTable),
      where: where(EventTicket.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventTicket.t),
      orderByList: orderByList?.call(EventTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventTicket]s in the list and returns the deleted rows.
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
  Future<List<EventTicket>> delete(
    _is.DatabaseSession session,
    List<EventTicket> rows, {
    _is.OrderByBuilder<EventTicketTable>? orderBy,
    _is.OrderByListBuilder<EventTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventTicket>(
      rows,
      orderBy: orderBy?.call(EventTicket.t),
      orderByList: orderByList?.call(EventTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventTicket].
  Future<EventTicket> deleteRow(
    _is.DatabaseSession session,
    EventTicket row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventTicket>(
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
  Future<List<EventTicket>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTicketTable> where,
    _is.OrderByBuilder<EventTicketTable>? orderBy,
    _is.OrderByListBuilder<EventTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventTicket>(
      where: where(EventTicket.t),
      orderBy: orderBy?.call(EventTicket.t),
      orderByList: orderByList?.call(EventTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTicketTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventTicket>(
      where: where?.call(EventTicket.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventTicket] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTicketTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventTicket>(
      where: where(EventTicket.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventTicketAttachRowRepository {
  const EventTicketAttachRowRepository._();

  /// Creates a relation between the given [EventTicket] and [EventRegistration]
  /// by setting the [EventTicket]'s foreign key `registrationId` to refer to the [EventRegistration].
  Future<void> registration(
    _is.DatabaseSession session,
    EventTicket eventTicket,
    _i27uzliw.EventRegistration registration, {
    _is.Transaction? transaction,
  }) async {
    if (eventTicket.id == null) {
      throw ArgumentError.notNull('eventTicket.id');
    }
    if (registration.id == null) {
      throw ArgumentError.notNull('registration.id');
    }

    var $eventTicket = eventTicket.copyWith(registrationId: registration.id);
    await session.db.updateRow<EventTicket>(
      $eventTicket,
      columns: [EventTicket.t.registrationId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [EventTicket] and [Event]
  /// by setting the [EventTicket]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    EventTicket eventTicket,
    _iu57571s.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (eventTicket.id == null) {
      throw ArgumentError.notNull('eventTicket.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $eventTicket = eventTicket.copyWith(eventId: event.id);
    await session.db.updateRow<EventTicket>(
      $eventTicket,
      columns: [EventTicket.t.eventId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [EventTicket] and [UserProfile]
  /// by setting the [EventTicket]'s foreign key `participantId` to refer to the [UserProfile].
  Future<void> participant(
    _is.DatabaseSession session,
    EventTicket eventTicket,
    _ir2mn8w1.UserProfile participant, {
    _is.Transaction? transaction,
  }) async {
    if (eventTicket.id == null) {
      throw ArgumentError.notNull('eventTicket.id');
    }
    if (participant.id == null) {
      throw ArgumentError.notNull('participant.id');
    }

    var $eventTicket = eventTicket.copyWith(participantId: participant.id);
    await session.db.updateRow<EventTicket>(
      $eventTicket,
      columns: [EventTicket.t.participantId],
      transaction: transaction,
    );
  }
}
