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
import 'event_ticket.dart' as _iju0rfeh;
import 'ticket_check_in.dart' as _iiq4cqh0;

abstract class RegistrationWithTicket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RegistrationWithTicket._({
    required this.registration,
    required this.event,
    this.ticket,
    required this.organizerName,
    required this.participantName,
    this.checkIn,
  });

  factory RegistrationWithTicket({
    required _i27uzliw.EventRegistration registration,
    required _iu57571s.Event event,
    _iju0rfeh.EventTicket? ticket,
    required String organizerName,
    required String participantName,
    _iiq4cqh0.TicketCheckIn? checkIn,
  }) = _RegistrationWithTicketImpl;

  factory RegistrationWithTicket.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RegistrationWithTicket(
      registration: _ive253sl.Protocol()
          .deserialize<_i27uzliw.EventRegistration>(
            jsonSerialization['registration'],
          ),
      event: _ive253sl.Protocol().deserialize<_iu57571s.Event>(
        jsonSerialization['event'],
      ),
      ticket: jsonSerialization['ticket'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_iju0rfeh.EventTicket>(
              jsonSerialization['ticket'],
            ),
      organizerName: jsonSerialization['organizerName'] as String,
      participantName: jsonSerialization['participantName'] as String,
      checkIn: jsonSerialization['checkIn'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_iiq4cqh0.TicketCheckIn>(
              jsonSerialization['checkIn'],
            ),
    );
  }

  _i27uzliw.EventRegistration registration;

  _iu57571s.Event event;

  _iju0rfeh.EventTicket? ticket;

  String organizerName;

  String participantName;

  _iiq4cqh0.TicketCheckIn? checkIn;

  /// Returns a shallow copy of this [RegistrationWithTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RegistrationWithTicket copyWith({
    _i27uzliw.EventRegistration? registration,
    _iu57571s.Event? event,
    _iju0rfeh.EventTicket? ticket =
        const _UndefinedRegistrationWithTicket$ticket(),
    String? organizerName,
    String? participantName,
    _iiq4cqh0.TicketCheckIn? checkIn =
        const _UndefinedRegistrationWithTicket$checkIn(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RegistrationWithTicket',
      'registration': registration.toJson(),
      'event': event.toJson(),
      if (ticket != null) 'ticket': ticket?.toJson(),
      'organizerName': organizerName,
      'participantName': participantName,
      if (checkIn != null) 'checkIn': checkIn?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RegistrationWithTicket',
      'registration': registration.toJsonForProtocol(),
      'event': event.toJsonForProtocol(),
      if (ticket != null) 'ticket': ticket?.toJsonForProtocol(),
      'organizerName': organizerName,
      'participantName': participantName,
      if (checkIn != null) 'checkIn': checkIn?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedRegistrationWithTicket$ticket extends _isc.UndefinedSentinel
    implements _iju0rfeh.EventTicket {
  const _UndefinedRegistrationWithTicket$ticket();
}

class _UndefinedRegistrationWithTicket$checkIn extends _isc.UndefinedSentinel
    implements _iiq4cqh0.TicketCheckIn {
  const _UndefinedRegistrationWithTicket$checkIn();
}

class _RegistrationWithTicketImpl extends RegistrationWithTicket {
  _RegistrationWithTicketImpl({
    required _i27uzliw.EventRegistration registration,
    required _iu57571s.Event event,
    _iju0rfeh.EventTicket? ticket,
    required String organizerName,
    required String participantName,
    _iiq4cqh0.TicketCheckIn? checkIn,
  }) : super._(
         registration: registration,
         event: event,
         ticket: ticket,
         organizerName: organizerName,
         participantName: participantName,
         checkIn: checkIn,
       );

  /// Returns a shallow copy of this [RegistrationWithTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RegistrationWithTicket copyWith({
    _i27uzliw.EventRegistration? registration,
    _iu57571s.Event? event,
    _iju0rfeh.EventTicket? ticket =
        const _UndefinedRegistrationWithTicket$ticket(),
    String? organizerName,
    String? participantName,
    _iiq4cqh0.TicketCheckIn? checkIn =
        const _UndefinedRegistrationWithTicket$checkIn(),
  }) {
    return RegistrationWithTicket(
      registration: registration ?? this.registration.copyWith(),
      event: event ?? this.event.copyWith(),
      ticket: ticket is _isc.UndefinedSentinel
          ? this.ticket?.copyWith()
          : ticket,
      organizerName: organizerName ?? this.organizerName,
      participantName: participantName ?? this.participantName,
      checkIn: checkIn is _isc.UndefinedSentinel
          ? this.checkIn?.copyWith()
          : checkIn,
    );
  }
}
