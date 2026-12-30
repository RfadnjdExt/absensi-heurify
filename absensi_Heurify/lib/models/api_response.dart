import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class ApiResponse<T> with _$ApiResponse<T> {
  const factory ApiResponse.success({
    required final T data,
    required final String message,
    required final int statusCode,
  }) = ApiSuccess<T>;

  const factory ApiResponse.error({
    required final String message,
    required final int statusCode,
    required final dynamic errors,
  }) = ApiError<T>;

  factory ApiResponse.fromJson(
    final Map<String, dynamic> json,
    final T Function(Object? json) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);
}
