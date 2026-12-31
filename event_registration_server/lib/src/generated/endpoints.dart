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
import 'dart:typed_data' as _idt;
import 'package:event_registration_server/src/generated/event_status.dart'
    as _i8gk2xkh;
import 'package:event_registration_server/src/generated/event_type.dart'
    as _iwpkvdzo;
import 'package:event_registration_server/src/generated/registration_status.dart'
    as _iz4mao28;
import 'package:event_registration_server/src/generated/user_role.dart'
    as _i50zwjw1;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/auth_app_endpoint.dart' as _if157plt;
import '../endpoints/event_endpoint.dart' as _icw8lb6p;
import '../endpoints/organizer_endpoint.dart' as _iqabi5q3;
import '../endpoints/registration_endpoint.dart' as _ii8lddo2;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'authApp': _if157plt.AuthAppEndpoint()
        ..initialize(
          server,
          'authApp',
          null,
        ),
      'event': _icw8lb6p.EventEndpoint()
        ..initialize(
          server,
          'event',
          null,
        ),
      'organizer': _iqabi5q3.OrganizerEndpoint()
        ..initialize(
          server,
          'organizer',
          null,
        ),
      'registration': _ii8lddo2.RegistrationEndpoint()
        ..initialize(
          server,
          'registration',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['authApp'] = _is.EndpointConnector(
      name: 'authApp',
      endpoint: endpoints['authApp']!,
      methodConnectors: {
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i50zwjw1.UserRole>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['authApp'] as _if157plt.AuthAppEndpoint).register(
                    session,
                    fullName: params['fullName'],
                    email: params['email'],
                    password: params['password'],
                    role: params['role'],
                    phone: params['phone'],
                    organization: params['organization'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['authApp'] as _if157plt.AuthAppEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authApp'] as _if157plt.AuthAppEndpoint)
                  .getMyProfile(session),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'organization': _is.ParameterDescription(
              name: 'organization',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authApp'] as _if157plt.AuthAppEndpoint)
                  .updateMyProfile(
                    session,
                    fullName: params['fullName'],
                    phone: params['phone'],
                    organization: params['organization'],
                    bio: params['bio'],
                  ),
        ),
        'signOutAllSessions': _is.MethodConnector(
          name: 'signOutAllSessions',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['authApp'] as _if157plt.AuthAppEndpoint)
                  .signOutAllSessions(session),
        ),
      },
    );
    connectors['event'] = _is.EndpointConnector(
      name: 'event',
      endpoint: endpoints['event']!,
      methodConnectors: {
        'getCategories': _is.MethodConnector(
          name: 'getCategories',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint)
                  .getCategories(session),
        ),
        'listEvents': _is.MethodConnector(
          name: 'listEvents',
          params: {
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'eventType': _is.ParameterDescription(
              name: 'eventType',
              type: _is.getType<_iwpkvdzo.EventType?>(),
              nullable: true,
            ),
            'startAfter': _is.ParameterDescription(
              name: 'startAfter',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'startBefore': _is.ParameterDescription(
              name: 'startBefore',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'upcomingOnly': _is.ParameterDescription(
              name: 'upcomingOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'newestFirst': _is.ParameterDescription(
              name: 'newestFirst',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).listEvents(
                    session,
                    searchQuery: params['searchQuery'],
                    category: params['category'],
                    eventType: params['eventType'],
                    startAfter: params['startAfter'],
                    startBefore: params['startBefore'],
                    upcomingOnly: params['upcomingOnly'],
                    newestFirst: params['newestFirst'],
                  ),
        ),
        'getEventDetails': _is.MethodConnector(
          name: 'getEventDetails',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint)
                  .getEventDetails(
                    session,
                    eventId: params['eventId'],
                  ),
        ),
        'uploadBanner': _is.MethodConnector(
          name: 'uploadBanner',
          params: {
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'data': _is.ParameterDescription(
              name: 'data',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).uploadBanner(
                    session,
                    fileName: params['fileName'],
                    data: params['data'],
                  ),
        ),
        'createEvent': _is.MethodConnector(
          name: 'createEvent',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bannerUrl': _is.ParameterDescription(
              name: 'bannerUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'bannerStoragePath': _is.ParameterDescription(
              name: 'bannerStoragePath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'venue': _is.ParameterDescription(
              name: 'venue',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'meetingUrl': _is.ParameterDescription(
              name: 'meetingUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'eventType': _is.ParameterDescription(
              name: 'eventType',
              type: _is.getType<_iwpkvdzo.EventType>(),
              nullable: false,
            ),
            'startTime': _is.ParameterDescription(
              name: 'startTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'endTime': _is.ParameterDescription(
              name: 'endTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'registrationDeadline': _is.ParameterDescription(
              name: 'registrationDeadline',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'capacity': _is.ParameterDescription(
              name: 'capacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'publishImmediately': _is.ParameterDescription(
              name: 'publishImmediately',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).createEvent(
                    session,
                    title: params['title'],
                    description: params['description'],
                    category: params['category'],
                    bannerUrl: params['bannerUrl'],
                    bannerStoragePath: params['bannerStoragePath'],
                    venue: params['venue'],
                    location: params['location'],
                    meetingUrl: params['meetingUrl'],
                    eventType: params['eventType'],
                    startTime: params['startTime'],
                    endTime: params['endTime'],
                    registrationDeadline: params['registrationDeadline'],
                    capacity: params['capacity'],
                    publishImmediately: params['publishImmediately'],
                  ),
        ),
        'updateEvent': _is.MethodConnector(
          name: 'updateEvent',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bannerUrl': _is.ParameterDescription(
              name: 'bannerUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'bannerStoragePath': _is.ParameterDescription(
              name: 'bannerStoragePath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'venue': _is.ParameterDescription(
              name: 'venue',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'meetingUrl': _is.ParameterDescription(
              name: 'meetingUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'eventType': _is.ParameterDescription(
              name: 'eventType',
              type: _is.getType<_iwpkvdzo.EventType>(),
              nullable: false,
            ),
            'startTime': _is.ParameterDescription(
              name: 'startTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'endTime': _is.ParameterDescription(
              name: 'endTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'registrationDeadline': _is.ParameterDescription(
              name: 'registrationDeadline',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'capacity': _is.ParameterDescription(
              name: 'capacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).updateEvent(
                    session,
                    eventId: params['eventId'],
                    title: params['title'],
                    description: params['description'],
                    category: params['category'],
                    bannerUrl: params['bannerUrl'],
                    bannerStoragePath: params['bannerStoragePath'],
                    venue: params['venue'],
                    location: params['location'],
                    meetingUrl: params['meetingUrl'],
                    eventType: params['eventType'],
                    startTime: params['startTime'],
                    endTime: params['endTime'],
                    registrationDeadline: params['registrationDeadline'],
                    capacity: params['capacity'],
                  ),
        ),
        'updateEventStatus': _is.MethodConnector(
          name: 'updateEventStatus',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i8gk2xkh.EventStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint)
                  .updateEventStatus(
                    session,
                    eventId: params['eventId'],
                    status: params['status'],
                  ),
        ),
        'deleteEvent': _is.MethodConnector(
          name: 'deleteEvent',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).deleteEvent(
                    session,
                    eventId: params['eventId'],
                  ),
        ),
        'getMyOrganizedEvents': _is.MethodConnector(
          name: 'getMyOrganizedEvents',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint)
                  .getMyOrganizedEvents(session),
        ),
      },
    );
    connectors['organizer'] = _is.EndpointConnector(
      name: 'organizer',
      endpoint: endpoints['organizer']!,
      methodConnectors: {
        'getDashboardStats': _is.MethodConnector(
          name: 'getDashboardStats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organizer'] as _iqabi5q3.OrganizerEndpoint)
                  .getDashboardStats(session),
        ),
        'getEventParticipants': _is.MethodConnector(
          name: 'getEventParticipants',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'statusFilter': _is.ParameterDescription(
              name: 'statusFilter',
              type: _is.getType<_iz4mao28.RegistrationStatus?>(),
              nullable: true,
            ),
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organizer'] as _iqabi5q3.OrganizerEndpoint)
                  .getEventParticipants(
                    session,
                    eventId: params['eventId'],
                    statusFilter: params['statusFilter'],
                    searchQuery: params['searchQuery'],
                  ),
        ),
        'cancelParticipantRegistration': _is.MethodConnector(
          name: 'cancelParticipantRegistration',
          params: {
            'registrationId': _is.ParameterDescription(
              name: 'registrationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organizer'] as _iqabi5q3.OrganizerEndpoint)
                  .cancelParticipantRegistration(
                    session,
                    registrationId: params['registrationId'],
                  ),
        ),
        'lookupTicket': _is.MethodConnector(
          name: 'lookupTicket',
          params: {
            'codeOrQrPayload': _is.ParameterDescription(
              name: 'codeOrQrPayload',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organizer'] as _iqabi5q3.OrganizerEndpoint)
                  .lookupTicket(
                    session,
                    codeOrQrPayload: params['codeOrQrPayload'],
                    eventId: params['eventId'],
                  ),
        ),
        'checkInTicket': _is.MethodConnector(
          name: 'checkInTicket',
          params: {
            'codeOrQrPayload': _is.ParameterDescription(
              name: 'codeOrQrPayload',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'method': _is.ParameterDescription(
              name: 'method',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organizer'] as _iqabi5q3.OrganizerEndpoint)
                  .checkInTicket(
                    session,
                    codeOrQrPayload: params['codeOrQrPayload'],
                    eventId: params['eventId'],
                    method: params['method'],
                    notes: params['notes'],
                  ),
        ),
      },
    );
    connectors['registration'] = _is.EndpointConnector(
      name: 'registration',
      endpoint: endpoints['registration']!,
      methodConnectors: {
        'registerForEvent': _is.MethodConnector(
          name: 'registerForEvent',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['registration'] as _ii8lddo2.RegistrationEndpoint)
                      .registerForEvent(
                        session,
                        eventId: params['eventId'],
                        notes: params['notes'],
                      ),
        ),
        'cancelRegistration': _is.MethodConnector(
          name: 'cancelRegistration',
          params: {
            'registrationId': _is.ParameterDescription(
              name: 'registrationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['registration'] as _ii8lddo2.RegistrationEndpoint)
                      .cancelRegistration(
                        session,
                        registrationId: params['registrationId'],
                      ),
        ),
        'getMyRegistrations': _is.MethodConnector(
          name: 'getMyRegistrations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['registration'] as _ii8lddo2.RegistrationEndpoint)
                      .getMyRegistrations(session),
        ),
        'getMyTickets': _is.MethodConnector(
          name: 'getMyTickets',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['registration'] as _ii8lddo2.RegistrationEndpoint)
                      .getMyTickets(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
