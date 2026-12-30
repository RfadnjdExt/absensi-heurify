import 'package:freezed_annotation/freezed_annotation.dart';

part 'micro_win_model.freezed.dart';
part 'micro_win_model.g.dart';

@freezed
abstract class MicroWin with _$MicroWin {
  const factory MicroWin({
    required final String id,
    required final String employeeId,
    required final DateTime date,
    required final String title,
    required final String description,
    required final String category,
    required final int moodScore,
    required final bool isCelebrated,
    required final DateTime createdAt,
  }) = _MicroWin;

  factory MicroWin.fromJson(final Map<String, dynamic> json) =>
      _$MicroWinFromJson(json);
}

@freezed
abstract class CreateMicroWinRequest with _$CreateMicroWinRequest {
  const factory CreateMicroWinRequest({
    required final String employeeId,
    required final DateTime date,
    required final String title,
    required final String description,
    required final String category,
    required final int moodScore,
  }) = _CreateMicroWinRequest;

  factory CreateMicroWinRequest.fromJson(final Map<String, dynamic> json) =>
      _$CreateMicroWinRequestFromJson(json);
}

@freezed
abstract class MicroWinSummary with _$MicroWinSummary {
  const factory MicroWinSummary({
    required final String employeeId,
    required final DateTime periodStart,
    required final DateTime periodEnd,
    required final int totalWins,
    required final int averageMoodScore,
    required final List<String> topCategories,
    required final List<String> insights,
  }) = _MicroWinSummary;

  factory MicroWinSummary.fromJson(final Map<String, dynamic> json) =>
      _$MicroWinSummaryFromJson(json);
}
