class CheckInModel {
  const CheckInModel({required this.recipientId, required this.message});

  final String recipientId;
  final String message;

  Map<String, dynamic> toJson() => {
        'recipient_id': recipientId,
        'message': message,
      };
}
