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
import 'event_registration.dart' as _i27uzliw;
import 'ticket_status.dart' as _i6gr5kxf;
import 'user_profile.dart' as _ir2mn8w1;

abstract class EventTicket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _ive253sl.Protocol().deserialize<_i27uzliw.EventRegistration>(
              jsonSerialization['registration'],
            ),
      eventId: jsonSerialization['eventId'] as int,
      event: jsonSerialization['event'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_iu57571s.Event>(
              jsonSerialization['event'],
            ),
      participantId: jsonSerialization['participantId'] as int,
      participant: jsonSerialization['participant'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['participant'],
            ),
      ticketCode: jsonSerialization['ticketCode'] as String,
      qrPayload: jsonSerialization['qrPayload'] as String,
      status: _i6gr5kxf.TicketStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      issuedAt: jsonSerialization['issuedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['issuedAt']),
      usedAt: jsonSerialization['usedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['usedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [EventTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? usedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedEventTicket$registration extends _isc.UndefinedSentinel
    implements _i27uzliw.EventRegistration {
  const _UndefinedEventTicket$registration();
}

class _UndefinedEventTicket$event extends _isc.UndefinedSentinel
    implements _iu57571s.Event {
  const _UndefinedEventTicket$event();
}

class _UndefinedEventTicket$participant extends _isc.UndefinedSentinel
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
  @_isc.useResult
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
    DateTime? usedAt = const _isc.$UndefinedDateTime(),
  }) {
    return EventTicket(
      id: id is int? ? id : this.id,
      registrationId: registrationId ?? this.registrationId,
      registration: registration is _isc.UndefinedSentinel
          ? this.registration?.copyWith()
          : registration,
      eventId: eventId ?? this.eventId,
      event: event is _isc.UndefinedSentinel ? this.event?.copyWith() : event,
      participantId: participantId ?? this.participantId,
      participant: participant is _isc.UndefinedSentinel
          ? this.participant?.copyWith()
          : participant,
      ticketCode: ticketCode ?? this.ticketCode,
      qrPayload: qrPayload ?? this.qrPayload,
      status: status ?? this.status,
      issuedAt: issuedAt ?? this.issuedAt,
      usedAt: usedAt is _isc.UndefinedSentinel ? this.usedAt : usedAt,
    );
  }
}
