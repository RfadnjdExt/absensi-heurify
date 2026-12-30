import 'package:equatable/equatable.dart';

abstract class QuietCheckInEvent extends Equatable {
  const QuietCheckInEvent();

  @override
  List<Object?> get props => [];
}

class SendQuietCheckInToBuddy extends QuietCheckInEvent {
  final String buddyId;
  final String note;

  const SendQuietCheckInToBuddy({required this.buddyId, required this.note});

  @override
  List<Object?> get props => [buddyId, note];
}

class FetchBuddyStatus extends QuietCheckInEvent {
  const FetchBuddyStatus();
}