import 'package:flutter_bloc/flutter_bloc.dart';
import 'live_team_hub_event.dart';
import 'live_team_hub_state.dart';

class LiveTeamHubBloc extends Bloc<LiveTeamHubEvent, LiveTeamHubState> {
  LiveTeamHubBloc() : super(const LiveTeamHubInitial()) {
    on<FetchOverlapWindows>((final event, final emit) async {
      emit(const LiveTeamHubLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        emit(const OverlapWindowsLoaded(windows: []));
      } catch (e) {
        emit(LiveTeamHubError(message: e.toString()));
      }
    });

    on<FetchRhythmDrift>((final event, final emit) async {
      emit(const LiveTeamHubLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        emit(const RhythmDriftLoaded(isDrifting: false, driftLevel: 'stable'));
      } catch (e) {
        emit(LiveTeamHubError(message: e.toString()));
      }
    });

    on<SendQuietCheckIn>((final event, final emit) {
      emit(QuietCheckInSent(targetMemberId: event.targetMemberId));
    });

    on<ToggleFreshStartMode>((final event, final emit) {
      final current = state;
      bool isActive = false;
      if (current is FreshStartModeToggled) {
        isActive = !current.isActive;
      }
      emit(FreshStartModeToggled(isActive: isActive));
    });
  }
}