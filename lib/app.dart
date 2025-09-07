import 'dart:typed_data';
import 'package:app_chup_anh/view/RemoveBG_Screen.dart';
import 'package:image/image.dart' as img;


import 'package:app_chup_anh/view/Account_Screen.dart';
import 'package:app_chup_anh/view/Add_Text_Screen.dart';
import 'package:app_chup_anh/view/Adjust_Screen.dart';
import 'package:app_chup_anh/view/Apply_Blur_Screen.dart';
import 'package:app_chup_anh/view/Compress_Screen.dart';
import 'package:app_chup_anh/view/Discover_Screen.dart';
import 'package:app_chup_anh/view/Edit_Photo_Screen.dart';
import 'package:app_chup_anh/view/FeedBack_Screen.dart';
import 'package:app_chup_anh/view/Filter_Screen.dart';
import 'package:app_chup_anh/view/Fit_Screen.dart';
import 'package:app_chup_anh/view/Photo_college_Screen.dart';
import 'package:app_chup_anh/view/Quick_Edit_Screen.dart';
import 'package:app_chup_anh/view/Tint_Screen.dart';
import 'package:app_chup_anh/view/WallpaperDetail_Screen.dart';
import 'package:app_chup_anh/view/auth_screen.dart';
import 'package:app_chup_anh/view/home-screen.dart';
import 'package:app_chup_anh/viewModels/Tint_viewModels.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'view/splash_screen.dart';


/// Widget gốc của toàn bộ ứng dụng.
/// Định nghĩa theme và điều hướng giữa các màn hình.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PhotoApp',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: {
        '/auth': (_) => AuthScreen(),
        '/home': (_) => HomeScreen(),
        '/Photo Collage': (_) => PhotoCollegeScreen(),
        '/Compress': (_) => CompressImageScreen(),
        '/Quick Edit': (_) => QuickEditScreen(),
        '/Edit Photo': (_) => EditPhotoScreen(),
        '/Account': (_) => AccountScreen(),
        '/Discover': (_) => DiscoverScreen(),
        '/Feed Back': (_) => FeedbackScreen(),
        '/Splash': (_) => SplashScreen(),
        '/RemoveBG': (_) => RemoveBgScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/Tint') {
          final args = settings.arguments as Map<String, dynamic>;
          final imageBytes = args['imageBytes'] as Uint8List;
          final decodedImage = args['decodedImage'] as img.Image;
          return MaterialPageRoute(
            builder: (_) => TintScreen(
              imageBytes: imageBytes,
              decodedImage: decodedImage,
            ),
          );
        }
        if (settings.name == '/Fit') {
          final args = settings.arguments as Map<String, dynamic>;
          final imageBytes = args['imageBytes'] as Uint8List;
          final decodedImage = args['decodedImage'] as img.Image;
          return MaterialPageRoute(
            builder: (_) => FitScreen(
              imageBytes: imageBytes,
              decodedImage: decodedImage,
            ),
          );
        }
        if (settings.name == '/AddText') {
          final args = settings.arguments as Map<String, dynamic>;
          final imageBytes = args['imageBytes'] as Uint8List;
          final decodedImage = args['decodedImage'] as img.Image;
          return MaterialPageRoute(
            builder: (_) => AddTextScreen(
              imageBytes: imageBytes,
              decodedImage: decodedImage,
            ),
          );
        }
        if (settings.name == '/ApplyBlur') {
          final args = settings.arguments as Map<String, dynamic>;
          final imageBytes = args['imageBytes'] as Uint8List;
          final decodedImage = args['decodedImage'] as img.Image;
          return MaterialPageRoute(
            builder: (_) => ApplyBlurScreen(
              imageBytes: imageBytes,
              decodedImage: decodedImage,
            ),
          );
        }
        if (settings.name == '/Adjust') {
          final args = settings.arguments as Map<String, dynamic>;
          final imageBytes = args['imageBytes'] as Uint8List;
          final decodedImage = args['decodedImage'] as img.Image;
          return MaterialPageRoute(
            builder: (_) => AdjustPhotoScreen(
              imageBytes: imageBytes,
              decodedImage: decodedImage,
            ),
          );
        }
        if (settings.name == '/Filter') {
          final args = settings.arguments as Map<String, dynamic>;
          final imageBytes = args['imageBytes'] as Uint8List;
          final decodedImage = args['decodedImage'] as img.Image;
          return MaterialPageRoute(
            builder: (_) => FilterScreen(
              imageBytes: imageBytes,
              decodedImage: decodedImage,
            ),
          );
        }

        return null;
      },
    );
  }
}
