// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) =>
    _LoginRequest(
      employeeId: json['employeeId'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$LoginRequestToJson(_LoginRequest instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'password': instance.password,
    };

_LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    _LoginResponse(
      token: json['token'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseToJson(_LoginResponse instance) =>
    <String, dynamic>{'token': instance.token, 'user': instance.user};

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  email: json['email'] as String,
  fullName: json['fullName'] as String,
  role: json['role'] as String,
  department: json['department'] as String,
  avatarUrl: json['avatarUrl'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'email': instance.email,
  'fullName': instance.fullName,
  'role': instance.role,
  'department': instance.department,
  'avatarUrl': instance.avatarUrl,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

_BiometricLoginRequest _$BiometricLoginRequestFromJson(
  Map<String, dynamic> json,
) => _BiometricLoginRequest(
  employeeId: json['employeeId'] as String,
  biometricTemplateId: json['biometricTemplateId'] as String,
);

Map<String, dynamic> _$BiometricLoginRequestToJson(
  _BiometricLoginRequest instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'biometricTemplateId': instance.biometricTemplateId,
};
