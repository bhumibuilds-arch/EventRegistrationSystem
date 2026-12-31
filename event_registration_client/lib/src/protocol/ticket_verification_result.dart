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

abstract class TicketVerificationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TicketVerificationResult._({
    required this.valid,
    required this.alreadyCheckedIn,
    required this.message,
    this.ticket,
    this.event,
    this.registration,
    this.participantName,
    this.participantEmail,
    this.checkIn,
  });

  factory TicketVerificationResult({
    required bool valid,
    required bool alreadyCheckedIn,
    required String message,
    _iju0rfeh.EventTicket? ticket,
    _iu57571s.Event? event,
    _i27uzliw.EventRegistration? registration,
    String? participantName,
    String? participantEmail,
    _iiq4cqh0.TicketCheckIn? checkIn,
  }) = _TicketVerificationResultImpl;

  factory TicketVerificationResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TicketVerificationResult(
      valid: _isc.BoolJsonExtension.fromJson(jsonSerialization['valid']),
      alreadyCheckedIn: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['alreadyCheckedIn'],
      ),
      message: jsonSerialization['message'] as String,
      ticket: jsonSerialization['ticket'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_iju0rfeh.EventTicket>(
              jsonSerialization['ticket'],
            ),
      event: jsonSerialization['event'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_iu57571s.Event>(
              jsonSerialization['event'],
            ),
      registration: jsonSerialization['registration'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_i27uzliw.EventRegistration>(
              jsonSerialization['registration'],
            ),
      participantName: jsonSerialization['participantName'] as String?,
      participantEmail: jsonSerialization['participantEmail'] as String?,
      checkIn: jsonSerialization['checkIn'] == null
          ? null
          : _ive253sl.Protocol().deserialize<_iiq4cqh0.TicketCheckIn>(
              jsonSerialization['checkIn'],
            ),
    );
  }

  bool valid;

  bool alreadyCheckedIn;

  String message;

  _iju0rfeh.EventTicket? ticket;

  _iu57571s.Event? event;

  _i27uzliw.EventRegistration? registration;

  String? participantName;

  String? participantEmail;

  _iiq4cqh0.TicketCheckIn? checkIn;

  /// Returns a shallow copy of this [TicketVerificationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TicketVerificationResult copyWith({
    bool? valid,
    bool? alreadyCheckedIn,
    String? message,
    _iju0rfeh.EventTicket? ticket =
        const _UndefinedTicketVerificationResult$ticket(),
    _iu57571s.Event? event = const _UndefinedTicketVerificationResult$event(),
    _i27uzliw.EventRegistration? registration =
        const _UndefinedTicketVerificationResult$registration(),
    String? participantName,
    String? participantEmail,
    _iiq4cqh0.TicketCheckIn? checkIn =
        const _UndefinedTicketVerificationResult$checkIn(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TicketVerificationResult',
      'valid': valid,
      'alreadyCheckedIn': alreadyCheckedIn,
      'message': message,
      if (ticket != null) 'ticket': ticket?.toJson(),
      if (event != null) 'event': event?.toJson(),
      if (registration != null) 'registration': registration?.toJson(),
      if (participantName != null) 'participantName': participantName,
      if (participantEmail != null) 'participantEmail': participantEmail,
      if (checkIn != null) 'checkIn': checkIn?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TicketVerificationResult',
      'valid': valid,
      'alreadyCheckedIn': alreadyCheckedIn,
      'message': message,
      if (ticket != null) 'ticket': ticket?.toJsonForProtocol(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      if (registration != null)
        'registration': registration?.toJsonForProtocol(),
      if (participantName != null) 'participantName': participantName,
      if (participantEmail != null) 'participantEmail': participantEmail,
      if (checkIn != null) 'checkIn': checkIn?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTicketVerificationResult$ticket extends _isc.UndefinedSentinel
    implements _iju0rfeh.EventTicket {
  const _UndefinedTicketVerificationResult$ticket();
}

class _UndefinedTicketVerificationResult$event extends _isc.UndefinedSentinel
    implements _iu57571s.Event {
  const _UndefinedTicketVerificationResult$event();
}

class _UndefinedTicketVerificationResult$registration
    extends _isc.UndefinedSentinel
    implements _i27uzliw.EventRegistration {
  const _UndefinedTicketVerificationResult$registration();
}

class _UndefinedTicketVerificationResult$checkIn extends _isc.UndefinedSentinel
    implements _iiq4cqh0.TicketCheckIn {
  const _UndefinedTicketVerificationResult$checkIn();
}

class _TicketVerificationResultImpl extends TicketVerificationResult {
  _TicketVerificationResultImpl({
    required bool valid,
    required bool alreadyCheckedIn,
    required String message,
    _iju0rfeh.EventTicket? ticket,
    _iu57571s.Event? event,
    _i27uzliw.EventRegistration? registration,
    String? participantName,
    String? participantEmail,
    _iiq4cqh0.TicketCheckIn? checkIn,
  }) : super._(
         valid: valid,
         alreadyCheckedIn: alreadyCheckedIn,
         message: message,
         ticket: ticket,
         event: event,
         registration: registration,
         participantName: participantName,
         participantEmail: participantEmail,
         checkIn: checkIn,
       );

  /// Returns a shallow copy of this [TicketVerificationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TicketVerificationResult copyWith({
    bool? valid,
    bool? alreadyCheckedIn,
    String? message,
    _iju0rfeh.EventTicket? ticket =
        const _UndefinedTicketVerificationResult$ticket(),
    _iu57571s.Event? event = const _UndefinedTicketVerificationResult$event(),
    _i27uzliw.EventRegistration? registration =
        const _UndefinedTicketVerificationResult$registration(),
    Object? participantName = _Undefined,
    Object? participantEmail = _Undefined,
    _iiq4cqh0.TicketCheckIn? checkIn =
        const _UndefinedTicketVerificationResult$checkIn(),
  }) {
    return TicketVerificationResult(
      valid: valid ?? this.valid,
      alreadyCheckedIn: alreadyCheckedIn ?? this.alreadyCheckedIn,
      message: message ?? this.message,
      ticket: ticket is _isc.UndefinedSentinel
          ? this.ticket?.copyWith()
          : ticket,
      event: event is _isc.UndefinedSentinel ? this.event?.copyWith() : event,
      registration: registration is _isc.UndefinedSentinel
          ? this.registration?.copyWith()
          : registration,
      participantName: participantName is String?
          ? participantName
          : this.participantName,
      participantEmail: participantEmail is String?
          ? participantEmail
          : this.participantEmail,
      checkIn: checkIn is _isc.UndefinedSentinel
          ? this.checkIn?.copyWith()
          : checkIn,
    );
  }
}
