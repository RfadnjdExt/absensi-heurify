import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/micro_win_model.dart';
import '../core/network/dio_client.dart';

abstract class MicroWinEvent extends Equatable {
  const MicroWinEvent();

  @override
  List<Object?> get props => [];
}

class CreateMicroWinRequested extends MicroWinEvent {
  final String employeeId;
  final DateTime date;
  final String title;
  final String description;
  final String category;
  final int moodScore;

  const CreateMicroWinRequested({
    required this.employeeId,
    required this.date,
    required this.title,
    required this.description,
    required this.category,
    required this.moodScore,
  });

  @override
  List<Object?> get props => [employeeId, date, title, description, category, moodScore];
}

class LoadMicroWinSummaryRequested extends MicroWinEvent {
  final String employeeId;
  final DateTime periodStart;
  final DateTime periodEnd;

  const LoadMicroWinSummaryRequested({
    required this.employeeId,
    required this.periodStart,
    required this.periodEnd,
  });

  @override
  List<Object?> get props => [employeeId, periodStart, periodEnd];
}

class CelebrateMicroWinRequested extends MicroWinEvent {
  final String employeeId;
  final String winId;

  const CelebrateMicroWinRequested({
    required this.employeeId,
    required this.winId,
  });

  @override
  List<Object?> get props => [employeeId, winId];
}

abstract class MicroWinState extends Equatable {
  const MicroWinState();

  @override
  List<Object?> get props => [];
}

class MicroWinInitial extends MicroWinState {
  const MicroWinInitial();
}

class MicroWinLoading extends MicroWinState {
  const MicroWinLoading();
}

class MicroWinCreated extends MicroWinState {
  final MicroWin win;

  const MicroWinCreated(this.win);

  @override
  List<Object?> get props => [win];
}

class MicroWinSummaryLoaded extends MicroWinState {
  final MicroWinSummary summary;

  const MicroWinSummaryLoaded(this.summary);

  @override
  List<Object?> get props => [summary];
}

class MicroWinCelebrated extends MicroWinState {
  const MicroWinCelebrated();
}

class MicroWinError extends MicroWinState {
  final String message;

  const MicroWinError(this.message);

  @override
  List<Object?> get props => [message];
}

class MicroWinBloc extends Bloc<MicroWinEvent, MicroWinState> {
  MicroWinBloc() : super(const MicroWinInitial()) {
    on<CreateMicroWinRequested>((final event, final emit) async {
      emit(const MicroWinLoading());
      try {
        final response = await DioClient.instance.post(
          '/micro-win/create',
          data: {
            'employee_id': event.employeeId,
            'date': event.date.toIso8601String(),
            'title': event.title,
            'description': event.description,
            'category': event.category,
            'mood_score': event.moodScore,
          },
        );
        if (response.statusCode == 200) {
          final win = MicroWin.fromJson(response.data);
          emit(MicroWinCreated(win));
        } else {
          emit(const MicroWinError('Gagal membuat micro-win.'));
        }
      } catch (e) {
        emit(MicroWinError('Terjadi kesalahan: $e'));
      }
    });

    on<LoadMicroWinSummaryRequested>((final event, final emit) async {
      emit(const MicroWinLoading());
      try {
        final response = await DioClient.instance.get(
          '/micro-win/summary?employee_id=${event.employeeId}'
          '&start=${event.periodStart.toIso8601String()}'
          '&end=${event.periodEnd.toIso8601String()}',
        );
        if (response.statusCode == 200) {
          final summary = MicroWinSummary.fromJson(response.data);
          emit(MicroWinSummaryLoaded(summary));
        } else {
          emit(const MicroWinError('Gagal memuat ringkasan micro-win.'));
        }
      } catch (e) {
        emit(MicroWinError('Terjadi kesalahan: $e'));
      }
    });

    on<CelebrateMicroWinRequested>((final event, final emit) async {
      emit(const MicroWinLoading());
      try {
        await DioClient.instance.post(
          '/micro-win/${event.winId}/celebrate',
          data: {
            'employee_id': event.employeeId,
          },
        );
        emit(const MicroWinCelebrated());
      } catch (e) {
        emit(MicroWinError('Gagal merayakan micro-win: $e'));
      }
    });
  }
}
