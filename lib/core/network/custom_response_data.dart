import 'package:json_annotation/json_annotation.dart';

part 'custom_response_data.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class CustomResponseData<T> {
  final bool? status;
  @JsonKey(name: 'msg')
  final String? message;
  final T? data;

  CustomResponseData({
    this.status,
    this.message,
    this.data,
  });

  factory CustomResponseData.fromJson(
          Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$CustomResponseDataFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$CustomResponseDataToJson(this, toJsonT);
}
