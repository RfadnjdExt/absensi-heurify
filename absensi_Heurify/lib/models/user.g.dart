// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  email: json['email'] as String,
  name: json['name'] as String,
  role: json['role'] as String,
  isBiometricEnabled: json['isBiometricEnabled'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'email': instance.email,
  'name': instance.name,
  'role': instance.role,
  'isBiometricEnabled': instance.isBiometricEnabled,
  'createdAt': instance.createdAt.toIso8601String(),
};
