import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthViewModels extends ChangeNotifier {
  bool _islogin = true; // Trạng thái đăng nhập
  bool get islogin => _islogin;
  TextEditingController nameController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Hàm đổi trạng thái form (Đăng nhập/Đăng ký)
  void toggleForm() {
    _islogin = !_islogin;
    notifyListeners();
  }

  // Đăng nhập với email
  Future<void> signInWithEmail(String email, String password, BuildContext context) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      // Lưu thông tin vào SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_email', email);
      await prefs.setString('user_name', nameController.text);  // Lưu tên nếu cần

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đăng nhập thành công')));
      Navigator.of(context).pushReplacementNamed('/home');
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đăng nhập không thành công')));
    }
  }

  // Đăng ký với email
  Future<void> registerWithEmail(String email, String password, BuildContext context) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);

      // Lưu thông tin vào SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_email', email);
      await prefs.setString('user_name', nameController.text);

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đăng ký thành công')));
      Navigator.of(context).pushReplacementNamed('/home');
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đăng ký không thành công')));
    }
  }

  // Đăng nhập với Google
  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn(); // Lấy user từ Google
      if (googleUser == null) {
        return;
      }

      final GoogleSignInAuthentication authentication = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
          accessToken: authentication.accessToken,
          idToken: authentication.idToken
      );

      await _auth.signInWithCredential(credential);

      // Lưu thông tin vào SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_email', googleUser.email);
      await prefs.setString('user_name', googleUser.displayName ?? ''); // Lưu tên người dùng

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đăng nhập bằng Google thành công')));
      Navigator.of(context).pushReplacementNamed('/home');
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đăng nhập không thành công')));
    }
  }
}
