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
import 'participant_record.dart' as _ij6weanb;

abstract class OrganizerDashboardStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrganizerDashboardStats._({
    required this.totalEvents,
    required this.publishedEvents,
    required this.draftEvents,
    required this.cancelledEvents,
    required this.upcomingEvents,
    required this.totalRegistrations,
    required this.confirmedRegistrations,
    required this.cancelledRegistrations,
    required this.totalCapacity,
    required this.availableSeats,
    required this.checkedInCount,
    required this.events,
    required this.recentRegistrations,
  });

  factory OrganizerDashboardStats({
    required int totalEvents,
    required int publishedEvents,
    required int draftEvents,
    required int cancelledEvents,
    required int upcomingEvents,
    required int totalRegistrations,
    required int confirmedRegistrations,
    required int cancelledRegistrations,
    required int totalCapacity,
    required int availableSeats,
    required int checkedInCount,
    required List<_iu57571s.Event> events,
    required List<_ij6weanb.ParticipantRecord> recentRegistrations,
  }) = _OrganizerDashboardStatsImpl;

  factory OrganizerDashboardStats.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganizerDashboardStats(
      totalEvents: jsonSerialization['totalEvents'] as int,
      publishedEvents: jsonSerialization['publishedEvents'] as int,
      draftEvents: jsonSerialization['draftEvents'] as int,
      cancelledEvents: jsonSerialization['cancelledEvents'] as int,
      upcomingEvents: jsonSerialization['upcomingEvents'] as int,
      totalRegistrations: jsonSerialization['totalRegistrations'] as int,
      confirmedRegistrations:
          jsonSerialization['confirmedRegistrations'] as int,
      cancelledRegistrations:
          jsonSerialization['cancelledRegistrations'] as int,
      totalCapacity: jsonSerialization['totalCapacity'] as int,
      availableSeats: jsonSerialization['availableSeats'] as int,
      checkedInCount: jsonSerialization['checkedInCount'] as int,
      events: _ive253sl.Protocol().deserialize<List<_iu57571s.Event>>(
        jsonSerialization['events'],
      ),
      recentRegistrations: _ive253sl.Protocol()
          .deserialize<List<_ij6weanb.ParticipantRecord>>(
            jsonSerialization['recentRegistrations'],
          ),
    );
  }

  int totalEvents;

  int publishedEvents;

  int draftEvents;

  int cancelledEvents;

  int upcomingEvents;

  int totalRegistrations;

  int confirmedRegistrations;

  int cancelledRegistrations;

  int totalCapacity;

  int availableSeats;

  int checkedInCount;

  List<_iu57571s.Event> events;

  List<_ij6weanb.ParticipantRecord> recentRegistrations;

  /// Returns a shallow copy of this [OrganizerDashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrganizerDashboardStats copyWith({
    int? totalEvents,
    int? publishedEvents,
    int? draftEvents,
    int? cancelledEvents,
    int? upcomingEvents,
    int? totalRegistrations,
    int? confirmedRegistrations,
    int? cancelledRegistrations,
    int? totalCapacity,
    int? availableSeats,
    int? checkedInCount,
    List<_iu57571s.Event>? events,
    List<_ij6weanb.ParticipantRecord>? recentRegistrations,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganizerDashboardStats',
      'totalEvents': totalEvents,
      'publishedEvents': publishedEvents,
      'draftEvents': draftEvents,
      'cancelledEvents': cancelledEvents,
      'upcomingEvents': upcomingEvents,
      'totalRegistrations': totalRegistrations,
      'confirmedRegistrations': confirmedRegistrations,
      'cancelledRegistrations': cancelledRegistrations,
      'totalCapacity': totalCapacity,
      'availableSeats': availableSeats,
      'checkedInCount': checkedInCount,
      'events': events.toJson(valueToJson: (v) => v.toJson()),
      'recentRegistrations': recentRegistrations.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganizerDashboardStats',
      'totalEvents': totalEvents,
      'publishedEvents': publishedEvents,
      'draftEvents': draftEvents,
      'cancelledEvents': cancelledEvents,
      'upcomingEvents': upcomingEvents,
      'totalRegistrations': totalRegistrations,
      'confirmedRegistrations': confirmedRegistrations,
      'cancelledRegistrations': cancelledRegistrations,
      'totalCapacity': totalCapacity,
      'availableSeats': availableSeats,
      'checkedInCount': checkedInCount,
      'events': events.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'recentRegistrations': recentRegistrations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OrganizerDashboardStatsImpl extends OrganizerDashboardStats {
  _OrganizerDashboardStatsImpl({
    required int totalEvents,
    required int publishedEvents,
    required int draftEvents,
    required int cancelledEvents,
    required int upcomingEvents,
    required int totalRegistrations,
    required int confirmedRegistrations,
    required int cancelledRegistrations,
    required int totalCapacity,
    required int availableSeats,
    required int checkedInCount,
    required List<_iu57571s.Event> events,
    required List<_ij6weanb.ParticipantRecord> recentRegistrations,
  }) : super._(
         totalEvents: totalEvents,
         publishedEvents: publishedEvents,
         draftEvents: draftEvents,
         cancelledEvents: cancelledEvents,
         upcomingEvents: upcomingEvents,
         totalRegistrations: totalRegistrations,
         confirmedRegistrations: confirmedRegistrations,
         cancelledRegistrations: cancelledRegistrations,
         totalCapacity: totalCapacity,
         availableSeats: availableSeats,
         checkedInCount: checkedInCount,
         events: events,
         recentRegistrations: recentRegistrations,
       );

  /// Returns a shallow copy of this [OrganizerDashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrganizerDashboardStats copyWith({
    int? totalEvents,
    int? publishedEvents,
    int? draftEvents,
    int? cancelledEvents,
    int? upcomingEvents,
    int? totalRegistrations,
    int? confirmedRegistrations,
    int? cancelledRegistrations,
    int? totalCapacity,
    int? availableSeats,
    int? checkedInCount,
    List<_iu57571s.Event>? events,
    List<_ij6weanb.ParticipantRecord>? recentRegistrations,
  }) {
    return OrganizerDashboardStats(
      totalEvents: totalEvents ?? this.totalEvents,
      publishedEvents: publishedEvents ?? this.publishedEvents,
      draftEvents: draftEvents ?? this.draftEvents,
      cancelledEvents: cancelledEvents ?? this.cancelledEvents,
      upcomingEvents: upcomingEvents ?? this.upcomingEvents,
      totalRegistrations: totalRegistrations ?? this.totalRegistrations,
      confirmedRegistrations:
          confirmedRegistrations ?? this.confirmedRegistrations,
      cancelledRegistrations:
          cancelledRegistrations ?? this.cancelledRegistrations,
      totalCapacity: totalCapacity ?? this.totalCapacity,
      availableSeats: availableSeats ?? this.availableSeats,
      checkedInCount: checkedInCount ?? this.checkedInCount,
      events: events ?? this.events.map((e0) => e0.copyWith()).toList(),
      recentRegistrations:
          recentRegistrations ??
          this.recentRegistrations.map((e0) => e0.copyWith()).toList(),
    );
  }
}
