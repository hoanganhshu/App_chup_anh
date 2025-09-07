import 'package:flutter/material.dart';

class FeedbackViewModel extends ChangeNotifier {
  String _feedback = "";
  bool _isSending = false;

  String get feedback => _feedback;
  bool get isSending => _isSending;

  void updateFeedback(String value) {
    _feedback = value;
    notifyListeners();
  }

  Future<void> sendFeedback(BuildContext context) async {
    if (_feedback.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng nhập nội dung góp ý")),
      );
      return;
    }

    _isSending = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2)); // Giả lập gửi API

    _isSending = false;
    _feedback = "";
    notifyListeners();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Cảm ơn bạn đã gửi góp ý!")),
    );
  }
}
