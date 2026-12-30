// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'queue_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QueueEntry _$QueueEntryFromJson(Map<String, dynamic> json) => _QueueEntry(
  id: json['id'] as String,
  type: json['type'] as String,
  data: json['data'] as Map<String, dynamic>,
  createdAt: DateTime.parse(json['createdAt'] as String),
  status: json['status'] as String? ?? 'pending',
  isEncrypted: json['isEncrypted'] as bool? ?? false,
);

Map<String, dynamic> _$QueueEntryToJson(_QueueEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'data': instance.data,
      'createdAt': instance.createdAt.toIso8601String(),
      'status': instance.status,
      'isEncrypted': instance.isEncrypted,
    };
