import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_model.freezed.dart';
part 'auth_model.g.dart';

@freezed
abstract class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    required final String employeeId,
    required final String password,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(final Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

@freezed
abstract class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    required final String token,
    required final User user,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(final Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
abstract class User with _$User {
  const factory User({
    required final String id,
    required final String employeeId,
    required final String email,
    required final String fullName,
    required final String role,
    required final String department,
    required final String? avatarUrl,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _User;

  factory User.fromJson(final Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
abstract class BiometricLoginRequest with _$BiometricLoginRequest {
  const factory BiometricLoginRequest({
    required final String employeeId,
    required final String biometricTemplateId,
  }) = _BiometricLoginRequest;

  factory BiometricLoginRequest.fromJson(final Map<String, dynamic> json) =>
      _$BiometricLoginRequestFromJson(json);
}
