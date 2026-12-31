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
import 'registration_status.dart' as _infnr7i7;
import 'user_profile.dart' as _ir2mn8w1;

abstract class EventRegistration
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _ive253sl.Protocol().deserialize<_iu57571s.Event>(
              jsonSerialization['event'],
            ),
      participantId: jsonSerialization['participantId'] as int,
      participant: jsonSerialization['participant'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['participant'],
            ),
      registrationCode: jsonSerialization['registrationCode'] as String,
      status: _infnr7i7.RegistrationStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      notes: jsonSerialization['notes'] as String?,
      registeredAt: jsonSerialization['registeredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['registeredAt'],
            ),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [EventRegistration]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedEventRegistration$event extends _isc.UndefinedSentinel
    implements _iu57571s.Event {
  const _UndefinedEventRegistration$event();
}

class _UndefinedEventRegistration$participant extends _isc.UndefinedSentinel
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
  @_isc.useResult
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
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return EventRegistration(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      event: event is _isc.UndefinedSentinel ? this.event?.copyWith() : event,
      participantId: participantId ?? this.participantId,
      participant: participant is _isc.UndefinedSentinel
          ? this.participant?.copyWith()
          : participant,
      registrationCode: registrationCode ?? this.registrationCode,
      status: status ?? this.status,
      notes: notes is String? ? notes : this.notes,
      registeredAt: registeredAt ?? this.registeredAt,
      cancelledAt: cancelledAt is _isc.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
