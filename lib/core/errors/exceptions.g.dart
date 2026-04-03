// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exceptions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServerException _$ServerExceptionFromJson(Map<String, dynamic> json) =>
    ServerException(
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ServerExceptionToJson(ServerException instance) =>
    <String, dynamic>{'code': instance.code, 'message': instance.message};

CacheException _$CacheExceptionFromJson(Map<String, dynamic> json) =>
    CacheException(json['message'] as String);

Map<String, dynamic> _$CacheExceptionToJson(CacheException instance) =>
    <String, dynamic>{'message': instance.message};

DatabaseException _$DatabaseExceptionFromJson(Map<String, dynamic> json) =>
    DatabaseException(json['message'] as String);

Map<String, dynamic> _$DatabaseExceptionToJson(DatabaseException instance) =>
    <String, dynamic>{'message': instance.message};

FireException _$FireExceptionFromJson(Map<String, dynamic> json) =>
    FireException(json['message'] as String);

Map<String, dynamic> _$FireExceptionToJson(FireException instance) =>
    <String, dynamic>{'message': instance.message};

UnauthorisedException _$UnauthorisedExceptionFromJson(
  Map<String, dynamic> json,
) => UnauthorisedException(json['message'] as String);

Map<String, dynamic> _$UnauthorisedExceptionToJson(
  UnauthorisedException instance,
) => <String, dynamic>{'message': instance.message};

FormatException _$FormatExceptionFromJson(Map<String, dynamic> json) =>
    FormatException(json['message'] as String);

Map<String, dynamic> _$FormatExceptionToJson(FormatException instance) =>
    <String, dynamic>{'message': instance.message};

SocialAuthException _$SocialAuthExceptionFromJson(Map<String, dynamic> json) =>
    SocialAuthException(json['message'] as String);

Map<String, dynamic> _$SocialAuthExceptionToJson(
  SocialAuthException instance,
) => <String, dynamic>{'message': instance.message};
