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
import 'event_status.dart' as _ip80g9gw;
import 'event_type.dart' as _in8qly3f;
import 'user_profile.dart' as _ir2mn8w1;

abstract class Event
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _ive253sl.Protocol().deserialize<_ir2mn8w1.UserProfile>(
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
      startTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startTime'],
      ),
      endTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['endTime'],
      ),
      registrationDeadline: _isc.DateTimeJsonExtension.fromJson(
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
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Event]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedEvent$organizer extends _isc.UndefinedSentinel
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
  @_isc.useResult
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
      organizer: organizer is _isc.UndefinedSentinel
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
