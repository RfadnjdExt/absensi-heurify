import 'package:flutter_bloc/flutter_bloc.dart';
import 'quiet_check_in_event.dart';
import 'quiet_check_in_state.dart';

class QuietCheckInBloc extends Bloc<QuietCheckInEvent, QuietCheckInState> {
  QuietCheckInBloc() : super(const QuietCheckInInitial()) {
    on<SendQuietCheckInToBuddy>((final event, final emit) {
      emit(QuietCheckInSent(buddyId: event.buddyId));
    });

    on<FetchBuddyStatus>((final event, final emit) async {
      emit(const QuietCheckInLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        emit(const BuddyStatusLoaded(buddyId: '-', status: 'available'));
      } catch (e) {
        emit(QuietCheckInError(message: e.toString()));
      }
    });
  }
}