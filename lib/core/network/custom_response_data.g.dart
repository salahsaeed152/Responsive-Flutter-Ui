// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_response_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomResponseData<T> _$CustomResponseDataFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => CustomResponseData<T>(
  status: json['status'] as bool?,
  message: json['msg'] as String?,
  data: _$nullableGenericFromJson(json['data'], fromJsonT),
);

Map<String, dynamic> _$CustomResponseDataToJson<T>(
  CustomResponseData<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'status': instance.status,
  'msg': instance.message,
  'data': _$nullableGenericToJson(instance.data, toJsonT),
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);
