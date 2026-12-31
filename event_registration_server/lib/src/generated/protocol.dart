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
import 'package:event_registration_server/src/generated/event.dart'
    as _i40915sd;
import 'package:event_registration_server/src/generated/event_details_view.dart'
    as _iko4v384;
import 'package:event_registration_server/src/generated/participant_record.dart'
    as _iz2t5vil;
import 'package:event_registration_server/src/generated/registration_with_ticket.dart'
    as _i1lxj1i2;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_it4z223c.AppException>,
          _is.getType<_iiv52hbg.BannerUploadResult>,
          _is.getType<_iu57571s.Event>,
          _is.getType<_i9usjy9a.EventDetailsView>,
          _is.getType<_i27uzliw.EventRegistration>,
          _is.getType<_ip80g9gw.EventStatus>,
          _is.getType<_iju0rfeh.EventTicket>,
          _is.getType<_in8qly3f.EventType>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iwx9ba2i.OrganizerDashboardStats>,
          _is.getType<_ij6weanb.ParticipantRecord>,
          _is.getType<_infnr7i7.RegistrationStatus>,
          _is.getType<_ijx2desq.RegistrationWithTicket>,
          _is.getType<_iiq4cqh0.TicketCheckIn>,
          _is.getType<_i6gr5kxf.TicketStatus>,
          _is.getType<_ijaqom4o.TicketVerificationResult>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_ir0y0iu6.UserRole>,
          _is.getType<_it4z223c.AppException?>,
          _is.getType<_iiv52hbg.BannerUploadResult?>,
          _is.getType<_iu57571s.Event?>,
          _is.getType<_i9usjy9a.EventDetailsView?>,
          _is.getType<_i27uzliw.EventRegistration?>,
          _is.getType<_ip80g9gw.EventStatus?>,
          _is.getType<_iju0rfeh.EventTicket?>,
          _is.getType<_in8qly3f.EventType?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iwx9ba2i.OrganizerDashboardStats?>,
          _is.getType<_ij6weanb.ParticipantRecord?>,
          _is.getType<_infnr7i7.RegistrationStatus?>,
          _is.getType<_ijx2desq.RegistrationWithTicket?>,
          _is.getType<_iiq4cqh0.TicketCheckIn?>,
          _is.getType<_i6gr5kxf.TicketStatus?>,
          _is.getType<_ijaqom4o.TicketVerificationResult?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<_ir0y0iu6.UserRole?>,
          _is.getType<List<_iu57571s.Event>>,
          _is.getType<List<_ij6weanb.ParticipantRecord>>,
          _is.getType<List<String>>,
          _is.getType<List<_iko4v384.EventDetailsView>>,
          _is.getType<List<_i40915sd.Event>>,
          _is.getType<List<_iz2t5vil.ParticipantRecord>>,
          _is.getType<List<_i1lxj1i2.RegistrationWithTicket>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'event_registration',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'organization',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'avatarUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user_profile_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'app_user_profile_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'app_user_profile_role_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'role',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'event',
      dartName: 'Event',
      schema: 'public',
      module: 'event_registration',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organizerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bannerUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'bannerStoragePath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'venue',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'meetingUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EventType',
        ),
        _isp.ColumnDefinition(
          name: 'startTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'endTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'registrationDeadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'capacity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'registeredCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EventStatus',
          columnDefault: '\'draft\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'event_fk_0',
          columns: ['organizerId'],
          referenceTable: 'app_user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'event_organizer_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'event_status_start_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'startTime',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'event_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'event_registration',
      dartName: 'EventRegistration',
      schema: 'public',
      module: 'event_registration',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'registrationCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RegistrationStatus',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'registeredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'event_registration_fk_0',
          columns: ['eventId'],
          referenceTable: 'event',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'event_registration_fk_1',
          columns: ['participantId'],
          referenceTable: 'app_user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'event_reg_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'registrationCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'event_reg_event_participant_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'participantId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'event_reg_participant_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'participantId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'event_reg_event_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'event_ticket',
      dartName: 'EventTicket',
      schema: 'public',
      module: 'event_registration',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'registrationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ticketCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'qrPayload',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TicketStatus',
        ),
        _isp.ColumnDefinition(
          name: 'issuedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'usedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'event_ticket_fk_0',
          columns: ['registrationId'],
          referenceTable: 'event_registration',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'event_ticket_fk_1',
          columns: ['eventId'],
          referenceTable: 'event',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'event_ticket_fk_2',
          columns: ['participantId'],
          referenceTable: 'app_user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'event_ticket_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ticketCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'event_ticket_reg_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'registrationId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'event_ticket_event_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'event_ticket_participant_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'participantId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ticket_check_in',
      dartName: 'TicketCheckIn',
      schema: 'public',
      module: 'event_registration',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ticketId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eventId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'checkedInById',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'checkedInAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'method',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ticket_check_in_fk_0',
          columns: ['ticketId'],
          referenceTable: 'event_ticket',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ticket_check_in_fk_1',
          columns: ['eventId'],
          referenceTable: 'event',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ticket_check_in_fk_2',
          columns: ['checkedInById'],
          referenceTable: 'app_user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ticket_checkin_ticket_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ticketId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ticket_checkin_event_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'eventId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_it4z223c.AppException?>()) {
      return (data != null ? _it4z223c.AppException.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiv52hbg.BannerUploadResult?>()) {
      return (data != null ? _iiv52hbg.BannerUploadResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iu57571s.Event?>()) {
      return (data != null ? _iu57571s.Event.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9usjy9a.EventDetailsView?>()) {
      return (data != null ? _i9usjy9a.EventDetailsView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i27uzliw.EventRegistration?>()) {
      return (data != null ? _i27uzliw.EventRegistration.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip80g9gw.EventStatus?>()) {
      return (data != null ? _ip80g9gw.EventStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iju0rfeh.EventTicket?>()) {
      return (data != null ? _iju0rfeh.EventTicket.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in8qly3f.EventType?>()) {
      return (data != null ? _in8qly3f.EventType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwx9ba2i.OrganizerDashboardStats?>()) {
      return (data != null
              ? _iwx9ba2i.OrganizerDashboardStats.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ij6weanb.ParticipantRecord?>()) {
      return (data != null ? _ij6weanb.ParticipantRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_infnr7i7.RegistrationStatus?>()) {
      return (data != null ? _infnr7i7.RegistrationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijx2desq.RegistrationWithTicket?>()) {
      return (data != null
              ? _ijx2desq.RegistrationWithTicket.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iiq4cqh0.TicketCheckIn?>()) {
      return (data != null ? _iiq4cqh0.TicketCheckIn.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6gr5kxf.TicketStatus?>()) {
      return (data != null ? _i6gr5kxf.TicketStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijaqom4o.TicketVerificationResult?>()) {
      return (data != null
              ? _ijaqom4o.TicketVerificationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir0y0iu6.UserRole?>()) {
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
    if (t == List<_iko4v384.EventDetailsView>) {
      return (data as List)
              .map((e) => deserialize<_iko4v384.EventDetailsView>(e))
              .toList()
          as T;
    }
    if (t == List<_i40915sd.Event>) {
      return (data as List).map((e) => deserialize<_i40915sd.Event>(e)).toList()
          as T;
    }
    if (t == List<_iz2t5vil.ParticipantRecord>) {
      return (data as List)
              .map((e) => deserialize<_iz2t5vil.ParticipantRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_i1lxj1i2.RegistrationWithTicket>) {
      return (data as List)
              .map((e) => deserialize<_i1lxj1i2.RegistrationWithTicket>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('event_registration', this);
    _iacs.Protocol().registerHostProtocol('event_registration', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iu57571s.Event:
        return _iu57571s.Event.t;
      case _i27uzliw.EventRegistration:
        return _i27uzliw.EventRegistration.t;
      case _iju0rfeh.EventTicket:
        return _iju0rfeh.EventTicket.t;
      case _iiq4cqh0.TicketCheckIn:
        return _iiq4cqh0.TicketCheckIn.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
