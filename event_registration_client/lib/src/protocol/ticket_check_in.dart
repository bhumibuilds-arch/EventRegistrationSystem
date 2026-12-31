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
import 'package:event_registration_client/src/protocol/protocol.dart'
    as _ive253sl;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'event.dart' as _iu57571s;
import 'event_ticket.dart' as _iju0rfeh;
import 'user_profile.dart' as _ir2mn8w1;

abstract class TicketCheckIn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _ive253sl.Protocol().deserialize<_iju0rfeh.EventTicket>(
              jsonSerialization['ticket'],
            ),
      eventId: jsonSerialization['eventId'] as int,
      event: jsonSerialization['event'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_iu57571s.Event>(
              jsonSerialization['event'],
            ),
      checkedInById: jsonSerialization['checkedInById'] as int,
      checkedInBy: jsonSerialization['checkedInBy'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['checkedInBy'],
            ),
      checkedInAt: jsonSerialization['checkedInAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['checkedInAt'],
            ),
      method: jsonSerialization['method'] as String,
      notes: jsonSerialization['notes'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [TicketCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTicketCheckIn$ticket extends _isc.UndefinedSentinel
    implements _iju0rfeh.EventTicket {
  const _UndefinedTicketCheckIn$ticket();
}

class _UndefinedTicketCheckIn$event extends _isc.UndefinedSentinel
    implements _iu57571s.Event {
  const _UndefinedTicketCheckIn$event();
}

class _UndefinedTicketCheckIn$checkedInBy extends _isc.UndefinedSentinel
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
  @_isc.useResult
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
      ticket: ticket is _isc.UndefinedSentinel
          ? this.ticket?.copyWith()
          : ticket,
      eventId: eventId ?? this.eventId,
      event: event is _isc.UndefinedSentinel ? this.event?.copyWith() : event,
      checkedInById: checkedInById ?? this.checkedInById,
      checkedInBy: checkedInBy is _isc.UndefinedSentinel
          ? this.checkedInBy?.copyWith()
          : checkedInBy,
      checkedInAt: checkedInAt ?? this.checkedInAt,
      method: method ?? this.method,
      notes: notes is String? ? notes : this.notes,
    );
  }
}
