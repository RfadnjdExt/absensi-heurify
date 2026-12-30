import 'package:flutter_bloc/flutter_bloc.dart';
import 'reconcile_timeline_event.dart';
import 'reconcile_timeline_state.dart';

class ReconcileTimelineBloc extends Bloc<ReconcileTimelineEvent, ReconcileTimelineState> {
  ReconcileTimelineBloc() : super(const ReconcileTimelineInitial()) {
    on<FetchReconcileTimeline>((final event, final emit) async {
      emit(const ReconcileTimelineLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        emit(const ReconcileTimelineLoaded(entries: []));
      } catch (e) {
        emit(ReconcileTimelineError(message: e.toString()));
      }
    });

    on<TriggerReconcile>((final event, final emit) async {
      emit(const ReconcileTimelineLoading());
      try {
        await Future.delayed(const Duration(seconds: 2));
        emit(const ReconcileTriggered(success: true));
      } catch (e) {
        emit(ReconcileTimelineError(message: e.toString()));
      }
    });
  }
}