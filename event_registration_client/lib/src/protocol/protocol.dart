/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:event_registration_client/src/protocol/event.dart' as _il2zyr5o;
import 'package:event_registration_client/src/protocol/event_details_view.dart'
    as _i364mq64;
import 'package:event_registration_client/src/protocol/participant_record.dart'
    as _iazeoti1;
import 'package:event_registration_client/src/protocol/registration_with_ticket.dart'
    as _ix7qdgld;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'app_exception.dart' as _it4z223c;
import 'banner_upload_result.dart' as _iiv52hbg;
import 'event.dart' as _iu57571s;
import 'event_details_view.dart' as _i9usjy9a;
import 'event_registration.dart' as _i27uzliw;
import 'event_status.dart' as _ip80g9gw;
import 'event_ticket.dart' as _iju0rfeh;
import 'event_type.dart' as _in8qly3f;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'organizer_dashboard_stats.dart' as _iwx9ba2i;
import 'participant_record.dart' as _ij6weanb;
import 'registration_status.dart' as _infnr7i7;
import 'registration_with_ticket.dart' as _ijx2desq;
import 'ticket_check_in.dart' as _iiq4cqh0;
import 'ticket_status.dart' as _i6gr5kxf;
import 'ticket_verification_result.dart' as _ijaqom4o;
import 'user_profile.dart' as _ir2mn8w1;
import 'user_role.dart' as _ir0y0iu6;
export 'app_exception.dart';
export 'banner_upload_result.dart';
export 'event.dart';
export 'event_details_view.dart';
export 'event_registration.dart';
export 'event_status.dart';
export 'event_ticket.dart';
export 'event_type.dart';
export 'greetings/greeting.dart';
export 'organizer_dashboard_stats.dart';
export 'participant_record.dart';
export 'registration_status.dart';
export 'registration_with_ticket.dart';
export 'ticket_check_in.dart';
export 'ticket_status.dart';
export 'ticket_verification_result.dart';
export 'user_profile.dart';
export 'user_role.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_it4z223c.AppException>,
          _isc.getType<_iiv52hbg.BannerUploadResult>,
          _isc.getType<_iu57571s.Event>,
          _isc.getType<_i9usjy9a.EventDetailsView>,
          _isc.getType<_i27uzliw.EventRegistration>,
          _isc.getType<_ip80g9gw.EventStatus>,
          _isc.getType<_iju0rfeh.EventTicket>,
          _isc.getType<_in8qly3f.EventType>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iwx9ba2i.OrganizerDashboardStats>,
          _isc.getType<_ij6weanb.ParticipantRecord>,
          _isc.getType<_infnr7i7.RegistrationStatus>,
          _isc.getType<_ijx2desq.RegistrationWithTicket>,
          _isc.getType<_iiq4cqh0.TicketCheckIn>,
          _isc.getType<_i6gr5kxf.TicketStatus>,
          _isc.getType<_ijaqom4o.TicketVerificationResult>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_ir0y0iu6.UserRole>,
          _isc.getType<_it4z223c.AppException?>,
          _isc.getType<_iiv52hbg.BannerUploadResult?>,
          _isc.getType<_iu57571s.Event?>,
          _isc.getType<_i9usjy9a.EventDetailsView?>,
          _isc.getType<_i27uzliw.EventRegistration?>,
          _isc.getType<_ip80g9gw.EventStatus?>,
          _isc.getType<_iju0rfeh.EventTicket?>,
          _isc.getType<_in8qly3f.EventType?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iwx9ba2i.OrganizerDashboardStats?>,
          _isc.getType<_ij6weanb.ParticipantRecord?>,
          _isc.getType<_infnr7i7.RegistrationStatus?>,
          _isc.getType<_ijx2desq.RegistrationWithTicket?>,
          _isc.getType<_iiq4cqh0.TicketCheckIn?>,
          _isc.getType<_i6gr5kxf.TicketStatus?>,
          _isc.getType<_ijaqom4o.TicketVerificationResult?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<_ir0y0iu6.UserRole?>,
          _isc.getType<List<_iu57571s.Event>>,
          _isc.getType<List<_ij6weanb.ParticipantRecord>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i364mq64.EventDetailsView>>,
          _isc.getType<List<_il2zyr5o.Event>>,
          _isc.getType<List<_iazeoti1.ParticipantRecord>>,
          _isc.getType<List<_ix7qdgld.RegistrationWithTicket>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AppException',
          'BannerUploadResult',
          'Event',
          'EventDetailsView',
          'EventRegistration',
          'EventStatus',
          'EventTicket',
          'EventType',
          'Greeting',
          'OrganizerDashboardStats',
          'ParticipantRecord',
          'RegistrationStatus',
          'RegistrationWithTicket',
          'TicketCheckIn',
          'TicketStatus',
          'TicketVerificationResult',
          'UserProfile',
          'UserRole',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _it4z223c.AppException) {
      return _it4z223c.AppException.fromJson(data) as T;
    }
    if (t == _iiv52hbg.BannerUploadResult) {
      return _iiv52hbg.BannerUploadResult.fromJson(data) as T;
    }
    if (t == _iu57571s.Event) {
      return _iu57571s.Event.fromJson(data) as T;
    }
    if (t == _i9usjy9a.EventDetailsView) {
      return _i9usjy9a.EventDetailsView.fromJson(data) as T;
    }
    if (t == _i27uzliw.EventRegistration) {
      return _i27uzliw.EventRegistration.fromJson(data) as T;
    }
    if (t == _ip80g9gw.EventStatus) {
      return _ip80g9gw.EventStatus.fromJson(data) as T;
    }
    if (t == _iju0rfeh.EventTicket) {
      return _iju0rfeh.EventTicket.fromJson(data) as T;
    }
    if (t == _in8qly3f.EventType) {
      return _in8qly3f.EventType.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iwx9ba2i.OrganizerDashboardStats) {
      return _iwx9ba2i.OrganizerDashboardStats.fromJson(data) as T;
    }
    if (t == _ij6weanb.ParticipantRecord) {
      return _ij6weanb.ParticipantRecord.fromJson(data) as T;
    }
    if (t == _infnr7i7.RegistrationStatus) {
      return _infnr7i7.RegistrationStatus.fromJson(data) as T;
    }
    if (t == _ijx2desq.RegistrationWithTicket) {
      return _ijx2desq.RegistrationWithTicket.fromJson(data) as T;
    }
    if (t == _iiq4cqh0.TicketCheckIn) {
      return _iiq4cqh0.TicketCheckIn.fromJson(data) as T;
    }
    if (t == _i6gr5kxf.TicketStatus) {
      return _i6gr5kxf.TicketStatus.fromJson(data) as T;
    }
    if (t == _ijaqom4o.TicketVerificationResult) {
      return _ijaqom4o.TicketVerificationResult.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _ir0y0iu6.UserRole) {
      return _ir0y0iu6.UserRole.fromJson(data) as T;
    }
    if (t == _isc.getType<_it4z223c.AppException?>()) {
      return (data != null ? _it4z223c.AppException.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiv52hbg.BannerUploadResult?>()) {
      return (data != null ? _iiv52hbg.BannerUploadResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iu57571s.Event?>()) {
      return (data != null ? _iu57571s.Event.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9usjy9a.EventDetailsView?>()) {
      return (data != null ? _i9usjy9a.EventDetailsView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i27uzliw.EventRegistration?>()) {
      return (data != null ? _i27uzliw.EventRegistration.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip80g9gw.EventStatus?>()) {
      return (data != null ? _ip80g9gw.EventStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iju0rfeh.EventTicket?>()) {
      return (data != null ? _iju0rfeh.EventTicket.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_in8qly3f.EventType?>()) {
      return (data != null ? _in8qly3f.EventType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwx9ba2i.OrganizerDashboardStats?>()) {
      return (data != null
              ? _iwx9ba2i.OrganizerDashboardStats.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ij6weanb.ParticipantRecord?>()) {
      return (data != null ? _ij6weanb.ParticipantRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_infnr7i7.RegistrationStatus?>()) {
      return (data != null ? _infnr7i7.RegistrationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijx2desq.RegistrationWithTicket?>()) {
      return (data != null
              ? _ijx2desq.RegistrationWithTicket.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iiq4cqh0.TicketCheckIn?>()) {
      return (data != null ? _iiq4cqh0.TicketCheckIn.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6gr5kxf.TicketStatus?>()) {
      return (data != null ? _i6gr5kxf.TicketStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijaqom4o.TicketVerificationResult?>()) {
      return (data != null
              ? _ijaqom4o.TicketVerificationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir0y0iu6.UserRole?>()) {
      return (data != null ? _ir0y0iu6.UserRole.fromJson(data) : null) as T;
    }
    if (t == List<_iu57571s.Event>) {
      return (data as List).map((e) => deserialize<_iu57571s.Event>(e)).toList()
          as T;
    }
    if (t == List<_ij6weanb.ParticipantRecord>) {
      return (data as List)
              .map((e) => deserialize<_ij6weanb.ParticipantRecord>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i364mq64.EventDetailsView>) {
      return (data as List)
              .map((e) => deserialize<_i364mq64.EventDetailsView>(e))
              .toList()
          as T;
    }
    if (t == List<_il2zyr5o.Event>) {
      return (data as List).map((e) => deserialize<_il2zyr5o.Event>(e)).toList()
          as T;
    }
    if (t == List<_iazeoti1.ParticipantRecord>) {
      return (data as List)
              .map((e) => deserialize<_iazeoti1.ParticipantRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_ix7qdgld.RegistrationWithTicket>) {
      return (data as List)
              .map((e) => deserialize<_ix7qdgld.RegistrationWithTicket>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _it4z223c.AppException => 'AppException',
      _iiv52hbg.BannerUploadResult => 'BannerUploadResult',
      _iu57571s.Event => 'Event',
      _i9usjy9a.EventDetailsView => 'EventDetailsView',
      _i27uzliw.EventRegistration => 'EventRegistration',
      _ip80g9gw.EventStatus => 'EventStatus',
      _iju0rfeh.EventTicket => 'EventTicket',
      _in8qly3f.EventType => 'EventType',
      _izw8z7ou.Greeting => 'Greeting',
      _iwx9ba2i.OrganizerDashboardStats => 'OrganizerDashboardStats',
      _ij6weanb.ParticipantRecord => 'ParticipantRecord',
      _infnr7i7.RegistrationStatus => 'RegistrationStatus',
      _ijx2desq.RegistrationWithTicket => 'RegistrationWithTicket',
      _iiq4cqh0.TicketCheckIn => 'TicketCheckIn',
      _i6gr5kxf.TicketStatus => 'TicketStatus',
      _ijaqom4o.TicketVerificationResult => 'TicketVerificationResult',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ir0y0iu6.UserRole => 'UserRole',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'event_registration.',
        '',
      );
    }

    switch (data) {
      case _it4z223c.AppException():
        return 'AppException';
      case _iiv52hbg.BannerUploadResult():
        return 'BannerUploadResult';
      case _iu57571s.Event():
        return 'Event';
      case _i9usjy9a.EventDetailsView():
        return 'EventDetailsView';
      case _i27uzliw.EventRegistration():
        return 'EventRegistration';
      case _ip80g9gw.EventStatus():
        return 'EventStatus';
      case _iju0rfeh.EventTicket():
        return 'EventTicket';
      case _in8qly3f.EventType():
        return 'EventType';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iwx9ba2i.OrganizerDashboardStats():
        return 'OrganizerDashboardStats';
      case _ij6weanb.ParticipantRecord():
        return 'ParticipantRecord';
      case _infnr7i7.RegistrationStatus():
        return 'RegistrationStatus';
      case _ijx2desq.RegistrationWithTicket():
        return 'RegistrationWithTicket';
      case _iiq4cqh0.TicketCheckIn():
        return 'TicketCheckIn';
      case _i6gr5kxf.TicketStatus():
        return 'TicketStatus';
      case _ijaqom4o.TicketVerificationResult():
        return 'TicketVerificationResult';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
      case _ir0y0iu6.UserRole():
        return 'UserRole';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppException') {
      return deserialize<_it4z223c.AppException>(data['data']);
    }
    if (dataClassName == 'BannerUploadResult') {
      return deserialize<_iiv52hbg.BannerUploadResult>(data['data']);
    }
    if (dataClassName == 'Event') {
      return deserialize<_iu57571s.Event>(data['data']);
    }
    if (dataClassName == 'EventDetailsView') {
      return deserialize<_i9usjy9a.EventDetailsView>(data['data']);
    }
    if (dataClassName == 'EventRegistration') {
      return deserialize<_i27uzliw.EventRegistration>(data['data']);
    }
    if (dataClassName == 'EventStatus') {
      return deserialize<_ip80g9gw.EventStatus>(data['data']);
    }
    if (dataClassName == 'EventTicket') {
      return deserialize<_iju0rfeh.EventTicket>(data['data']);
    }
    if (dataClassName == 'EventType') {
      return deserialize<_in8qly3f.EventType>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'OrganizerDashboardStats') {
      return deserialize<_iwx9ba2i.OrganizerDashboardStats>(data['data']);
    }
    if (dataClassName == 'ParticipantRecord') {
      return deserialize<_ij6weanb.ParticipantRecord>(data['data']);
    }
    if (dataClassName == 'RegistrationStatus') {
      return deserialize<_infnr7i7.RegistrationStatus>(data['data']);
    }
    if (dataClassName == 'RegistrationWithTicket') {
      return deserialize<_ijx2desq.RegistrationWithTicket>(data['data']);
    }
    if (dataClassName == 'TicketCheckIn') {
      return deserialize<_iiq4cqh0.TicketCheckIn>(data['data']);
    }
    if (dataClassName == 'TicketStatus') {
      return deserialize<_i6gr5kxf.TicketStatus>(data['data']);
    }
    if (dataClassName == 'TicketVerificationResult') {
      return deserialize<_ijaqom4o.TicketVerificationResult>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_ir0y0iu6.UserRole>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('event_registration', this);
    _iacc.Protocol().registerHostProtocol('event_registration', this);
  }

  @override
  String getModuleName() => 'event_registration';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
