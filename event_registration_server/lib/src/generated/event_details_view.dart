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
import 'package:event_registration_server/src/generated/protocol.dart'
    as _im8rqcfs;
import 'package:serverpod/serverpod.dart' as _is;
import 'event.dart' as _iu57571s;
import 'event_registration.dart' as _i27uzliw;
import 'event_ticket.dart' as _iju0rfeh;

abstract class EventDetailsView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  EventDetailsView._({
    required this.event,
    required this.organizerName,
    this.organizerOrganization,
    this.organizerBio,
    required this.availableSeats,
    required this.isRegistered,
    this.myRegistration,
    this.myTicket,
  });

  factory EventDetailsView({
    required _iu57571s.Event event,
    required String organizerName,
    String? organizerOrganization,
    String? organizerBio,
    required int availableSeats,
    required bool isRegistered,
    _i27uzliw.EventRegistration? myRegistration,
    _iju0rfeh.EventTicket? myTicket,
  }) = _EventDetailsViewImpl;

  factory EventDetailsView.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventDetailsView(
      event: _im8rqcfs.Protocol().deserialize<_iu57571s.Event>(
        jsonSerialization['event'],
      ),
      organizerName: jsonSerialization['organizerName'] as String,
      organizerOrganization:
          jsonSerialization['organizerOrganization'] as String?,
      organizerBio: jsonSerialization['organizerBio'] as String?,
      availableSeats: jsonSerialization['availableSeats'] as int,
      isRegistered: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isRegistered'],
      ),
      myRegistration: jsonSerialization['myRegistration'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_i27uzliw.EventRegistration>(
              jsonSerialization['myRegistration'],
            ),
      myTicket: jsonSerialization['myTicket'] == null
          ? null
          : _im8rqcfs.Protocol().deserialize<_iju0rfeh.EventTicket>(
              jsonSerialization['myTicket'],
            ),
    );
  }

  _iu57571s.Event event;

  String organizerName;

  String? organizerOrganization;

  String? organizerBio;

  int availableSeats;

  bool isRegistered;

  _i27uzliw.EventRegistration? myRegistration;

  _iju0rfeh.EventTicket? myTicket;

  /// Returns a shallow copy of this [EventDetailsView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventDetailsView copyWith({
    _iu57571s.Event? event,
    String? organizerName,
    String? organizerOrganization,
    String? organizerBio,
    int? availableSeats,
    bool? isRegistered,
    _i27uzliw.EventRegistration? myRegistration =
        const _UndefinedEventDetailsView$myRegistration(),
    _iju0rfeh.EventTicket? myTicket =
        const _UndefinedEventDetailsView$myTicket(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventDetailsView',
      'event': event.toJson(),
      'organizerName': organizerName,
      if (organizerOrganization != null)
        'organizerOrganization': organizerOrganization,
      if (organizerBio != null) 'organizerBio': organizerBio,
      'availableSeats': availableSeats,
      'isRegistered': isRegistered,
      if (myRegistration != null) 'myRegistration': myRegistration?.toJson(),
      if (myTicket != null) 'myTicket': myTicket?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventDetailsView',
      'event': event.toJsonForProtocol(),
      'organizerName': organizerName,
      if (organizerOrganization != null)
        'organizerOrganization': organizerOrganization,
      if (organizerBio != null) 'organizerBio': organizerBio,
      'availableSeats': availableSeats,
      'isRegistered': isRegistered,
      if (myRegistration != null)
        'myRegistration': myRegistration?.toJsonForProtocol(),
      if (myTicket != null) 'myTicket': myTicket?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedEventDetailsView$myRegistration extends _is.UndefinedSentinel
    implements _i27uzliw.EventRegistration {
  const _UndefinedEventDetailsView$myRegistration();
}

class _UndefinedEventDetailsView$myTicket extends _is.UndefinedSentinel
    implements _iju0rfeh.EventTicket {
  const _UndefinedEventDetailsView$myTicket();
}

class _EventDetailsViewImpl extends EventDetailsView {
  _EventDetailsViewImpl({
    required _iu57571s.Event event,
    required String organizerName,
    String? organizerOrganization,
    String? organizerBio,
    required int availableSeats,
    required bool isRegistered,
    _i27uzliw.EventRegistration? myRegistration,
    _iju0rfeh.EventTicket? myTicket,
  }) : super._(
         event: event,
         organizerName: organizerName,
         organizerOrganization: organizerOrganization,
         organizerBio: organizerBio,
         availableSeats: availableSeats,
         isRegistered: isRegistered,
         myRegistration: myRegistration,
         myTicket: myTicket,
       );

  /// Returns a shallow copy of this [EventDetailsView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventDetailsView copyWith({
    _iu57571s.Event? event,
    String? organizerName,
    Object? organizerOrganization = _Undefined,
    Object? organizerBio = _Undefined,
    int? availableSeats,
    bool? isRegistered,
    _i27uzliw.EventRegistration? myRegistration =
        const _UndefinedEventDetailsView$myRegistration(),
    _iju0rfeh.EventTicket? myTicket =
        const _UndefinedEventDetailsView$myTicket(),
  }) {
    return EventDetailsView(
      event: event ?? this.event.copyWith(),
      organizerName: organizerName ?? this.organizerName,
      organizerOrganization: organizerOrganization is String?
          ? organizerOrganization
          : this.organizerOrganization,
      organizerBio: organizerBio is String? ? organizerBio : this.organizerBio,
      availableSeats: availableSeats ?? this.availableSeats,
      isRegistered: isRegistered ?? this.isRegistered,
      myRegistration: myRegistration is _is.UndefinedSentinel
          ? this.myRegistration?.copyWith()
          : myRegistration,
      myTicket: myTicket is _is.UndefinedSentinel
          ? this.myTicket?.copyWith()
          : myTicket,
    );
  }
}
