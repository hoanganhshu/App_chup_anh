import 'package:app_chup_anh/viewModels/splash_viewModels.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lấy SplashViewModel từ Provider
    final vm = Provider.of<SplashViewModels>(context, listen: false);

    // Sử dụng addPostFrameCallback để gọi init sau khi build UI xong
    WidgetsBinding.instance.addPostFrameCallback((_) {
      vm.init(context); // Hàm này có thể trigger logic sau khi UI được build
    });

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          ),
        ),
        child: Center(
          child: Consumer<SplashViewModels>(
            builder: (_, vm, _) => AnimatedOpacity(
              opacity: vm.visible ? 1 : 0, // Khi visible = true, logo hiện dần lên
              duration: const Duration(seconds: 1),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/splash_screen.gif', width: 180),
                  const SizedBox(height: 30),
                  const Text(
                    'Photo App',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
