import 'package:freezed_annotation/freezed_annotation.dart';

part 'queue_entry.freezed.dart';
part 'queue_entry.g.dart';

@freezed
abstract class QueueEntry with _$QueueEntry {
  const factory QueueEntry({
    required final String id,
    required final String type,
    required final Map<String, dynamic> data,
    required final DateTime createdAt,
    @Default('pending') final String status,
    @Default(false) final bool isEncrypted,
  }) = _QueueEntry;

  factory QueueEntry.fromJson(final Map<String, dynamic> json) =>
      _$QueueEntryFromJson(json);
}
