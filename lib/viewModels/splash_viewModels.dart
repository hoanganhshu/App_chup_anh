import 'package:flutter/material.dart';


class SplashViewModels extends ChangeNotifier{
  bool _visible=false;
  bool get visible => _visible;

  // Kích hoạt animation mờ dần sau 0.2s
  void startAnimation(){
    Future.delayed(const Duration(microseconds: 200),(){
      _visible=true;
      notifyListeners();
    });

  }
  // Điều hướng sang màn hình chính sau 2s
  Future<void> navigateToNext(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));
    Navigator.of(context).pushReplacementNamed('/home');
  }
  // Hàm chính để khởi tạo animation và điều hướng
void init(BuildContext context){
    startAnimation();
    navigateToNext(context);
}

}


