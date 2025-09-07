import 'package:app_chup_anh/view/auth_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountViewModel extends ChangeNotifier {
  String _accountName = "Guest";
  String _accountEmail = ""; // Thêm email người dùng
  String get accountName => _accountName;
  String get accountEmail => _accountEmail;

  AccountViewModel() {
    _loadAccount();
  }

  Future<void> _loadAccount() async {
    final prefs = await SharedPreferences.getInstance();
    _accountName = prefs.getString('accountName') ?? "Guest";
    _accountEmail = prefs.getString('accountEmail') ?? ""; // Tải email từ SharedPreferences
    notifyListeners();
  }

  Future<void> _saveAccount() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('accountName', _accountName);
    await prefs.setString('accountEmail', _accountEmail); // Lưu email
  }

  Future<void> switchAccount(String newName, String newEmail) async {
    _accountName = newName;
    _accountEmail = newEmail;
    await _saveAccount();
    notifyListeners();
  }

  Future<void> logout(BuildContext context) async {
    _accountName = "Guest";
    _accountEmail = ""; // Reset email khi đăng xuất
    await _saveAccount();
    notifyListeners();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AuthScreen()),
    );
  }
}
