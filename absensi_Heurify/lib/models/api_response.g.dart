// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiSuccess<T> _$ApiSuccessFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => ApiSuccess<T>(
  data: fromJsonT(json['data']),
  message: json['message'] as String,
  statusCode: (json['statusCode'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ApiSuccessToJson<T>(
  ApiSuccess<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'data': toJsonT(instance.data),
  'message': instance.message,
  'statusCode': instance.statusCode,
  'runtimeType': instance.$type,
};

ApiError<T> _$ApiErrorFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => ApiError<T>(
  message: json['message'] as String,
  statusCode: (json['statusCode'] as num).toInt(),
  errors: json['errors'],
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ApiErrorToJson<T>(
  ApiError<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'message': instance.message,
  'statusCode': instance.statusCode,
  'errors': instance.errors,
  'runtimeType': instance.$type,
};
