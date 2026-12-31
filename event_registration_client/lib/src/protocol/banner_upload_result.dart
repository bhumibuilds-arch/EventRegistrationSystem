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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class BannerUploadResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BannerUploadResult._({
    required this.url,
    required this.storagePath,
  });

  factory BannerUploadResult({
    required String url,
    required String storagePath,
  }) = _BannerUploadResultImpl;

  factory BannerUploadResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return BannerUploadResult(
      url: jsonSerialization['url'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
    );
  }

  String url;

  String storagePath;

  /// Returns a shallow copy of this [BannerUploadResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BannerUploadResult copyWith({
    String? url,
    String? storagePath,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BannerUploadResult',
      'url': url,
      'storagePath': storagePath,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BannerUploadResult',
      'url': url,
      'storagePath': storagePath,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BannerUploadResultImpl extends BannerUploadResult {
  _BannerUploadResultImpl({
    required String url,
    required String storagePath,
  }) : super._(
         url: url,
         storagePath: storagePath,
       );

  /// Returns a shallow copy of this [BannerUploadResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BannerUploadResult copyWith({
    String? url,
    String? storagePath,
  }) {
    return BannerUploadResult(
      url: url ?? this.url,
      storagePath: storagePath ?? this.storagePath,
    );
  }
}
