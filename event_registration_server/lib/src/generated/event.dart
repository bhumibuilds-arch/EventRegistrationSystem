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
import 'event_status.dart' as _ip80g9gw;
import 'event_type.dart' as _in8qly3f;
import 'user_profile.dart' as _ir2mn8w1;

abstract class Event implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Event._({
    this.id,
    required this.organizerId,
    this.organizer,
    required this.title,
    required this.description,
    required this.category,
    this.bannerUrl,
    this.bannerStoragePath,
    required this.venue,
    required this.location,
    this.meetingUrl,
    required this.eventType,
    required this.startTime,
    required this.endTime,
    required this.registrationDeadline,
    required this.capacity,
    int? registeredCount,
    _ip80g9gw.EventStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : registeredCount = registeredCount ?? 0,
       status = status ?? _ip80g9gw.EventStatus.draft,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Event({
    int? id,
    required int organizerId,
    _ir2mn8w1.UserProfile? organizer,
    required String title,
    required String description,
    required String category,
    String? bannerUrl,
    String? bannerStoragePath,
    required String venue,
    required String location,
    String? meetingUrl,
    required _in8qly3f.EventType eventType,
    required DateTime startTime,
    required DateTime endTime,
    required DateTime registrationDeadline,
    required int capacity,
    int? registeredCount,
    _ip80g9gw.EventStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventImpl;

  factory Event.fromJson(Map<String, dynamic> jsonSerialization) {
    return Event(
      id: jsonSerialization['id'] as int?,
      organizerId: jsonSerialization['organizerId'] as int,
      organizer: jsonSerialization['organizer'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['organizer'],
            ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      bannerUrl: jsonSerialization['bannerUrl'] as String?,
      bannerStoragePath: jsonSerialization['bannerStoragePath'] as String?,
      venue: jsonSerialization['venue'] as String,
      location: jsonSerialization['location'] as String,
      meetingUrl: jsonSerialization['meetingUrl'] as String?,
      eventType: _in8qly3f.EventType.fromJson(
        (jsonSerialization['eventType'] as String),
      ),
      startTime: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startTime'],
      ),
      endTime: _is.DateTimeJsonExtension.fromJson(jsonSerialization['endTime']),
      registrationDeadline: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['registrationDeadline'],
      ),
      capacity: jsonSerialization['capacity'] as int,
      registeredCount: jsonSerialization['registeredCount'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _ip80g9gw.EventStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventTable();

  static const db = EventRepository._();

  @override
  int? id;

  int organizerId;

  _ir2mn8w1.UserProfile? organizer;

  String title;

  String description;

  String category;

  String? bannerUrl;

  String? bannerStoragePath;

  String venue;

  String location;

  String? meetingUrl;

  _in8qly3f.EventType eventType;

  DateTime startTime;

  DateTime endTime;

  DateTime registrationDeadline;

  int capacity;

  int registeredCount;

  _ip80g9gw.EventStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Event]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Event copyWith({
    int? id,
    int? organizerId,
    _ir2mn8w1.UserProfile? organizer = const _UndefinedEvent$organizer(),
    String? title,
    String? description,
    String? category,
    String? bannerUrl,
    String? bannerStoragePath,
    String? venue,
    String? location,
    String? meetingUrl,
    _in8qly3f.EventType? eventType,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? registrationDeadline,
    int? capacity,
    int? registeredCount,
    _ip80g9gw.EventStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Event',
      if (id != null) 'id': id,
      'organizerId': organizerId,
      if (organizer != null) 'organizer': organizer?.toJson(),
      'title': title,
      'description': description,
      'category': category,
      if (bannerUrl != null) 'bannerUrl': bannerUrl,
      if (bannerStoragePath != null) 'bannerStoragePath': bannerStoragePath,
      'venue': venue,
      'location': location,
      if (meetingUrl != null) 'meetingUrl': meetingUrl,
      'eventType': eventType.toJson(),
      'startTime': startTime.toJson(),
      'endTime': endTime.toJson(),
      'registrationDeadline': registrationDeadline.toJson(),
      'capacity': capacity,
      'registeredCount': registeredCount,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Event',
      if (id != null) 'id': id,
      'organizerId': organizerId,
      if (organizer != null) 'organizer': organizer?.toJsonForProtocol(),
      'title': title,
      'description': description,
      'category': category,
      if (bannerUrl != null) 'bannerUrl': bannerUrl,
      if (bannerStoragePath != null) 'bannerStoragePath': bannerStoragePath,
      'venue': venue,
      'location': location,
      if (meetingUrl != null) 'meetingUrl': meetingUrl,
      'eventType': eventType.toJson(),
      'startTime': startTime.toJson(),
      'endTime': endTime.toJson(),
      'registrationDeadline': registrationDeadline.toJson(),
      'capacity': capacity,
      'registeredCount': registeredCount,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EventInclude include({_ir2mn8w1.UserProfileInclude? organizer}) {
    return EventInclude._(organizer: organizer);
  }

  static EventIncludeList includeList({
    _is.WhereExpressionBuilder<EventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    EventInclude? include,
  }) {
    return EventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedEvent$organizer extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedEvent$organizer();
}

class _EventImpl extends Event {
  _EventImpl({
    int? id,
    required int organizerId,
    _ir2mn8w1.UserProfile? organizer,
    required String title,
    required String description,
    required String category,
    String? bannerUrl,
    String? bannerStoragePath,
    required String venue,
    required String location,
    String? meetingUrl,
    required _in8qly3f.EventType eventType,
    required DateTime startTime,
    required DateTime endTime,
    required DateTime registrationDeadline,
    required int capacity,
    int? registeredCount,
    _ip80g9gw.EventStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         organizerId: organizerId,
         organizer: organizer,
         title: title,
         description: description,
         category: category,
         bannerUrl: bannerUrl,
         bannerStoragePath: bannerStoragePath,
         venue: venue,
         location: location,
         meetingUrl: meetingUrl,
         eventType: eventType,
         startTime: startTime,
         endTime: endTime,
         registrationDeadline: registrationDeadline,
         capacity: capacity,
         registeredCount: registeredCount,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Event]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Event copyWith({
    Object? id = _Undefined,
    int? organizerId,
    _ir2mn8w1.UserProfile? organizer = const _UndefinedEvent$organizer(),
    String? title,
    String? description,
    String? category,
    Object? bannerUrl = _Undefined,
    Object? bannerStoragePath = _Undefined,
    String? venue,
    String? location,
    Object? meetingUrl = _Undefined,
    _in8qly3f.EventType? eventType,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? registrationDeadline,
    int? capacity,
    int? registeredCount,
    _ip80g9gw.EventStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Event(
      id: id is int? ? id : this.id,
      organizerId: organizerId ?? this.organizerId,
      organizer: organizer is _is.UndefinedSentinel
          ? this.organizer?.copyWith()
          : organizer,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      bannerUrl: bannerUrl is String? ? bannerUrl : this.bannerUrl,
      bannerStoragePath: bannerStoragePath is String?
          ? bannerStoragePath
          : this.bannerStoragePath,
      venue: venue ?? this.venue,
      location: location ?? this.location,
      meetingUrl: meetingUrl is String? ? meetingUrl : this.meetingUrl,
      eventType: eventType ?? this.eventType,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      registrationDeadline: registrationDeadline ?? this.registrationDeadline,
      capacity: capacity ?? this.capacity,
      registeredCount: registeredCount ?? this.registeredCount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EventUpdateTable extends _is.UpdateTable<EventTable> {
  EventUpdateTable(super.table);

  _is.ColumnValue<int, int> organizerId(int value) => _is.ColumnValue(
    table.organizerId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> bannerUrl(String? value) => _is.ColumnValue(
    table.bannerUrl,
    value,
  );

  _is.ColumnValue<String, String> bannerStoragePath(String? value) =>
      _is.ColumnValue(
        table.bannerStoragePath,
        value,
      );

  _is.ColumnValue<String, String> venue(String value) => _is.ColumnValue(
    table.venue,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<String, String> meetingUrl(String? value) => _is.ColumnValue(
    table.meetingUrl,
    value,
  );

  _is.ColumnValue<_in8qly3f.EventType, _in8qly3f.EventType> eventType(
    _in8qly3f.EventType value,
  ) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startTime(DateTime value) =>
      _is.ColumnValue(
        table.startTime,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endTime(DateTime value) =>
      _is.ColumnValue(
        table.endTime,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> registrationDeadline(DateTime value) =>
      _is.ColumnValue(
        table.registrationDeadline,
        value,
      );

  _is.ColumnValue<int, int> capacity(int value) => _is.ColumnValue(
    table.capacity,
    value,
  );

  _is.ColumnValue<int, int> registeredCount(int value) => _is.ColumnValue(
    table.registeredCount,
    value,
  );

  _is.ColumnValue<_ip80g9gw.EventStatus, _ip80g9gw.EventStatus> status(
    _ip80g9gw.EventStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class EventTable extends _is.Table<int?> {
  EventTable({super.tableRelation}) : super(tableName: 'event') {
    updateTable = EventUpdateTable(this);
    organizerId = _is.ColumnInt(
      'organizerId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    bannerUrl = _is.ColumnString(
      'bannerUrl',
      this,
    );
    bannerStoragePath = _is.ColumnString(
      'bannerStoragePath',
      this,
    );
    venue = _is.ColumnString(
      'venue',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    meetingUrl = _is.ColumnString(
      'meetingUrl',
      this,
    );
    eventType = _is.ColumnEnum(
      'eventType',
      this,
      _is.EnumSerialization.byName,
    );
    startTime = _is.ColumnDateTime(
      'startTime',
      this,
    );
    endTime = _is.ColumnDateTime(
      'endTime',
      this,
    );
    registrationDeadline = _is.ColumnDateTime(
      'registrationDeadline',
      this,
    );
    capacity = _is.ColumnInt(
      'capacity',
      this,
    );
    registeredCount = _is.ColumnInt(
      'registeredCount',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final EventUpdateTable updateTable;

  late final _is.ColumnInt organizerId;

  _ir2mn8w1.UserProfileTable? _organizer;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString category;

  late final _is.ColumnString bannerUrl;

  late final _is.ColumnString bannerStoragePath;

  late final _is.ColumnString venue;

  late final _is.ColumnString location;

  late final _is.ColumnString meetingUrl;

  late final _is.ColumnEnum<_in8qly3f.EventType> eventType;

  late final _is.ColumnDateTime startTime;

  late final _is.ColumnDateTime endTime;

  late final _is.ColumnDateTime registrationDeadline;

  late final _is.ColumnInt capacity;

  late final _is.ColumnInt registeredCount;

  late final _is.ColumnEnum<_ip80g9gw.EventStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ir2mn8w1.UserProfileTable get organizer {
    if (_organizer != null) return _organizer!;
    _organizer = _is.createRelationTable(
      relationFieldName: 'organizer',
      field: Event.t.organizerId,
      foreignField: _ir2mn8w1.UserProfile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ir2mn8w1.UserProfileTable(tableRelation: foreignTableRelation),
    );
    return _organizer!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    organizerId,
    title,
    description,
    category,
    bannerUrl,
    bannerStoragePath,
    venue,
    location,
    meetingUrl,
    eventType,
    startTime,
    endTime,
    registrationDeadline,
    capacity,
    registeredCount,
    status,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'organizer') {
      return organizer;
    }
    return null;
  }
}

class EventInclude extends _is.IncludeObject {
  EventInclude._({_ir2mn8w1.UserProfileInclude? organizer}) {
    _organizer = organizer;
  }

  _ir2mn8w1.UserProfileInclude? _organizer;

  @override
  Map<String, _is.Include?> get includes => {'organizer': _organizer};

  @override
  _is.Table<int?> get table => Event.t;
}

class EventIncludeList extends _is.IncludeList {
  EventIncludeList._({
    _is.WhereExpressionBuilder<EventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Event.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Event.t;
}

class EventRepository {
  const EventRepository._();

  final attachRow = const EventAttachRowRepository._();

  /// Returns a list of [Event]s matching the given query parameters.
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
  Future<List<Event>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    EventInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Event>(
      where: where?.call(Event.t),
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Event]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Event.t`.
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
  _ida.Stream<List<Event>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    EventInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Event>(
      where: where?.call(Event.t),
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Event] matching the given query parameters.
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
  Future<Event?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTable>? where,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    EventInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Event>(
      where: where?.call(Event.t),
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Event] by its [id] or null if no such row exists.
  Future<Event?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    EventInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Event>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Event]s in the list and returns the inserted rows.
  ///
  /// The returned [Event]s will have their `id` fields set.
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
  Future<List<Event>> insert(
    _is.DatabaseSession session,
    List<Event> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Event>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Event] and returns the inserted row.
  ///
  /// The returned [Event] will have its `id` field set.
  Future<Event> insertRow(
    _is.DatabaseSession session,
    Event row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Event>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Event]s in the list and returns the resulting rows.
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
  /// The returned [Event]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Event>> upsert(
    _is.DatabaseSession session,
    List<Event> rows, {
    required _is.ColumnSelections<EventTable> conflictColumns,
    _is.ColumnSelections<EventTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Event>(
      rows,
      conflictColumns: conflictColumns(Event.t),
      updateColumns: updateColumns?.call(Event.t),
      updateWhere: updateWhere?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Event] and returns the resulting row.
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
  /// The returned [Event] will have its `id` field set.
  Future<Event?> upsertRow(
    _is.DatabaseSession session,
    Event row, {
    required _is.ColumnSelections<EventTable> conflictColumns,
    _is.ColumnSelections<EventTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Event>(
      row,
      conflictColumns: conflictColumns(Event.t),
      updateColumns: updateColumns?.call(Event.t),
      updateWhere: updateWhere?.call(Event.t),
      transaction: transaction,
    );
  }

  /// Updates all [Event]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Event>> update(
    _is.DatabaseSession session,
    List<Event> rows, {
    _is.ColumnSelections<EventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Event>(
      rows,
      columns: columns?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Event]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Event> updateRow(
    _is.DatabaseSession session,
    Event row, {
    _is.ColumnSelections<EventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Event>(
      row,
      columns: columns?.call(Event.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Event] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Event?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Event>(
      id,
      columnValues: columnValues(Event.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Event]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Event>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Event>(
      columnValues: columnValues(Event.t.updateTable),
      where: where(Event.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Event]s in the list and returns the deleted rows.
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
  Future<List<Event>> delete(
    _is.DatabaseSession session,
    List<Event> rows, {
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Event>(
      rows,
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Event].
  Future<Event> deleteRow(
    _is.DatabaseSession session,
    Event row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Event>(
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
  Future<List<Event>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTable> where,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Event>(
      where: where(Event.t),
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Event>(
      where: where?.call(Event.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Event] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Event>(
      where: where(Event.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventAttachRowRepository {
  const EventAttachRowRepository._();

  /// Creates a relation between the given [Event] and [UserProfile]
  /// by setting the [Event]'s foreign key `organizerId` to refer to the [UserProfile].
  Future<void> organizer(
    _is.DatabaseSession session,
    Event event,
    _ir2mn8w1.UserProfile organizer, {
    _is.Transaction? transaction,
  }) async {
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }
    if (organizer.id == null) {
      throw ArgumentError.notNull('organizer.id');
    }

    var $event = event.copyWith(organizerId: organizer.id);
    await session.db.updateRow<Event>(
      $event,
      columns: [Event.t.organizerId],
      transaction: transaction,
    );
  }
}
