import 'package:app_chup_anh/viewModels/Account_viewModels.dart';
import 'package:app_chup_anh/viewModels/Apply_Blur_viewModels.dart';
import 'package:app_chup_anh/viewModels/Compress_viewModels.dart';
import 'package:app_chup_anh/viewModels/Discover_viewModels.dart';
import 'package:app_chup_anh/viewModels/Edit_Photo_viewModels.dart';
import 'package:app_chup_anh/viewModels/FeedBack_viewModels.dart';
import 'package:app_chup_anh/viewModels/Filter_viewModels.dart';
import 'package:app_chup_anh/viewModels/Fit_viewModels.dart';
import 'package:app_chup_anh/viewModels/Photo_College_viewModels.dart';
import 'package:app_chup_anh/viewModels/RemoveBG_viewModels.dart';
import 'package:app_chup_anh/viewModels/Tint_viewModels.dart';
import 'package:app_chup_anh/viewModels/Wallpaper_viewModels.dart';
import 'package:app_chup_anh/viewModels/add_Text_viewModels.dart';
import 'package:app_chup_anh/viewModels/adjust_viewModels.dart';
import 'package:app_chup_anh/viewModels/auth_viewModels.dart';
import 'package:app_chup_anh/viewModels/home_viewModels.dart';
import 'package:app_chup_anh/viewModels/quick_edit_viewModels.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:app_chup_anh/viewModels/splash_viewModels.dart';
import 'app.dart';
import 'package:flutter/material.dart';
import "package:firebase_core/firebase_core.dart";

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashViewModels()),
        ChangeNotifierProvider(create: (_)=>HomeViewModels()),
        ChangeNotifierProvider(create: (context)=>AuthViewModels()),
        ChangeNotifierProvider(create: (_)=>EditphotoViewModels()),
        ChangeNotifierProvider(create:  (_)=>QuickEditViewModels()),
        ChangeNotifierProvider(create: (_)=>RemoveBgViewModel()),


        ChangeNotifierProvider(create: (_)=>WallpaperViewModel()),
        ChangeNotifierProvider(create: (_)=>PhotoCollegeViewModels()),

        ChangeNotifierProvider(create: (_)=>FeedbackViewModel()),
        ChangeNotifierProvider(create: (_)=>DiscoverViewModel()),
        ChangeNotifierProvider(create: (_)=>CompressImageViewModel()),

        ChangeNotifierProvider(create: (_)=>AccountViewModel())
        // các ViewModel khác
      ],
      child: const MyApp(), // trong app.dart
    ),
  );
}

