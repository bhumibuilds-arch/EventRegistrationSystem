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
import 'event_registration.dart' as _i27uzliw;
import 'ticket_status.dart' as _i6gr5kxf;

abstract class ParticipantRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ParticipantRecord._({
    required this.registration,
    required this.participantName,
    required this.participantEmail,
    this.participantPhone,
    this.ticketCode,
    this.ticketStatus,
    this.checkedInAt,
  });

  factory ParticipantRecord({
    required _i27uzliw.EventRegistration registration,
    required String participantName,
    required String participantEmail,
    String? participantPhone,
    String? ticketCode,
    _i6gr5kxf.TicketStatus? ticketStatus,
    DateTime? checkedInAt,
  }) = _ParticipantRecordImpl;

  factory ParticipantRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ParticipantRecord(
      registration: _ive253sl.Protocol()
          .deserialize<_i27uzliw.EventRegistration>(
            jsonSerialization['registration'],
          ),
      participantName: jsonSerialization['participantName'] as String,
      participantEmail: jsonSerialization['participantEmail'] as String,
      participantPhone: jsonSerialization['participantPhone'] as String?,
      ticketCode: jsonSerialization['ticketCode'] as String?,
      ticketStatus: jsonSerialization['ticketStatus'] == null
          ? null
          : _i6gr5kxf.TicketStatus.fromJson(
              (jsonSerialization['ticketStatus'] as String),
            ),
      checkedInAt: jsonSerialization['checkedInAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['checkedInAt'],
            ),
    );
  }

  _i27uzliw.EventRegistration registration;

  String participantName;

  String participantEmail;

  String? participantPhone;

  String? ticketCode;

  _i6gr5kxf.TicketStatus? ticketStatus;

  DateTime? checkedInAt;

  /// Returns a shallow copy of this [ParticipantRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ParticipantRecord copyWith({
    _i27uzliw.EventRegistration? registration,
    String? participantName,
    String? participantEmail,
    String? participantPhone,
    String? ticketCode,
    _i6gr5kxf.TicketStatus? ticketStatus,
    DateTime? checkedInAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ParticipantRecord',
      'registration': registration.toJson(),
      'participantName': participantName,
      'participantEmail': participantEmail,
      if (participantPhone != null) 'participantPhone': participantPhone,
      if (ticketCode != null) 'ticketCode': ticketCode,
      if (ticketStatus != null) 'ticketStatus': ticketStatus?.toJson(),
      if (checkedInAt != null) 'checkedInAt': checkedInAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ParticipantRecord',
      'registration': registration.toJsonForProtocol(),
      'participantName': participantName,
      'participantEmail': participantEmail,
      if (participantPhone != null) 'participantPhone': participantPhone,
      if (ticketCode != null) 'ticketCode': ticketCode,
      if (ticketStatus != null) 'ticketStatus': ticketStatus?.toJson(),
      if (checkedInAt != null) 'checkedInAt': checkedInAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ParticipantRecordImpl extends ParticipantRecord {
  _ParticipantRecordImpl({
    required _i27uzliw.EventRegistration registration,
    required String participantName,
    required String participantEmail,
    String? participantPhone,
    String? ticketCode,
    _i6gr5kxf.TicketStatus? ticketStatus,
    DateTime? checkedInAt,
  }) : super._(
         registration: registration,
         participantName: participantName,
         participantEmail: participantEmail,
         participantPhone: participantPhone,
         ticketCode: ticketCode,
         ticketStatus: ticketStatus,
         checkedInAt: checkedInAt,
       );

  /// Returns a shallow copy of this [ParticipantRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ParticipantRecord copyWith({
    _i27uzliw.EventRegistration? registration,
    String? participantName,
    String? participantEmail,
    Object? participantPhone = _Undefined,
    Object? ticketCode = _Undefined,
    Object? ticketStatus = _Undefined,
    DateTime? checkedInAt = const _isc.$UndefinedDateTime(),
  }) {
    return ParticipantRecord(
      registration: registration ?? this.registration.copyWith(),
      participantName: participantName ?? this.participantName,
      participantEmail: participantEmail ?? this.participantEmail,
      participantPhone: participantPhone is String?
          ? participantPhone
          : this.participantPhone,
      ticketCode: ticketCode is String? ? ticketCode : this.ticketCode,
      ticketStatus: ticketStatus is _i6gr5kxf.TicketStatus?
          ? ticketStatus
          : this.ticketStatus,
      checkedInAt: checkedInAt is _isc.UndefinedSentinel
          ? this.checkedInAt
          : checkedInAt,
    );
  }
}
