import 'package:json_annotation/json_annotation.dart';

part 'exceptions.g.dart';

@JsonSerializable()
class ServerException {
  final int? code;
  final String? message;

  ServerException({this.code, this.message});

  factory ServerException.fromJson(Map<String, dynamic> json) =>
      _$ServerExceptionFromJson(json);

  Map<String, dynamic> toJson() => _$ServerExceptionToJson(this);
}

@JsonSerializable()
class CacheException implements Exception {
  final String message;
  CacheException(this.message);
  factory CacheException.fromJson(Map<String, dynamic> json) =>
      _$CacheExceptionFromJson(json);

  Map<String, dynamic> toJson() => _$CacheExceptionToJson(this);
}

@JsonSerializable()
class DatabaseException implements Exception {
  final String message;
  DatabaseException(this.message);
  factory DatabaseException.fromJson(Map<String, dynamic> json) =>
      _$DatabaseExceptionFromJson(json);

  Map<String, dynamic> toJson() => _$DatabaseExceptionToJson(this);
}

@JsonSerializable()
class FireException implements Exception {
  final String message;
  FireException(this.message);
  factory FireException.fromJson(Map<String, dynamic> json) =>
      _$FireExceptionFromJson(json);

  Map<String, dynamic> toJson() => _$FireExceptionToJson(this);
}

@JsonSerializable()
class UnauthorisedException implements Exception {
  final String message;
  UnauthorisedException(this.message);
  factory UnauthorisedException.fromJson(Map<String, dynamic> json) =>
      _$UnauthorisedExceptionFromJson(json);

  Map<String, dynamic> toJson() => _$UnauthorisedExceptionToJson(this);
}

@JsonSerializable()
class FormatException implements Exception {
  final String message;
  FormatException(this.message);
  factory FormatException.fromJson(Map<String, dynamic> json) =>
      _$FormatExceptionFromJson(json);

  Map<String, dynamic> toJson() => _$FormatExceptionToJson(this);
}

@JsonSerializable()
class SocialAuthException implements Exception {
  final String message;
  SocialAuthException(this.message);

  factory SocialAuthException.fromJson(Map<String, dynamic> json) =>
      _$SocialAuthExceptionFromJson(json);

  Map<String, dynamic> toJson() => _$SocialAuthExceptionToJson(this);
}
