import 'package:flutter/foundation.dart';

import '../models/check_in_model.dart';
import '../services/check_in_service.dart';

class CheckInProvider extends ChangeNotifier {
  CheckInProvider(this._service);

  final CheckInService _service;

  bool isLoading = false;
  String? errorMessage;

  Future<bool> send(final CheckInModel data) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      await _service.send(data);
      return true;
    } catch (e) {
      debugPrint('Quiet Check-In gagal: $e');
      errorMessage = 'Check-in gagal terkirim. Coba lagi nanti.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
