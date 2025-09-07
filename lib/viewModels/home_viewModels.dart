import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;


class HomeViewModels extends ChangeNotifier{


   void menuOnTap(String title, BuildContext context){
     switch(title){
       case "Photo Collage" :
         Navigator.of(context).pushNamed("/Photo Collage");
       case "RemoveBG" :
         Navigator.of(context).pushNamed("/RemoveBG");
       case "Compress" :
         Navigator.of(context).pushNamed("/Compress");
       case "Quick Edit" :
         Navigator.of(context).pushNamed("/Quick Edit");
       case "Edit Photo" :
         Navigator.of(context).pushNamed("/Edit Photo");

     }

   }

   void menuBottomOnTap(String title, BuildContext context){
     switch(title){
       case "Discover" :
         Navigator.of(context).pushNamed("/Discover");
       case "FeedBack" :
         Navigator.of(context).pushNamed("/Feed Back");
       case "Account" :
         Navigator.of(context).pushNamed("/Account");

     }

   }

   List<String> wallpapers = [];
   bool isLoadingWallpapers = false;
   Future<void> fetchNatureWallpapers() async {
     isLoadingWallpapers = true;
     // Đừng gọi notifyListeners() ngay ở đây

     const apiKey = 'fsBdvCxGPkzT9soHiREB3Ba5xwlWZGFdzVss5tCgDdPoQLHQ1wLsyslk';
     final url = Uri.parse('https://api.pexels.com/v1/search?query=nature&per_page=7');

     try {
       print("Making API request...");
       final response = await http.get(url, headers: {'Authorization': apiKey});

       print('Status Code: ${response.statusCode}');

       if (response.statusCode == 200) {
         final data = json.decode(response.body);
         print('API Response: $data');

         if (data['photos'] != null) {
           wallpapers = (data['photos'] as List)
               .map((photo) => photo['src']['portrait'] as String)
               .toList();
           print('Wallpapers: $wallpapers');
         } else {
           print('No photos found in the response.');
         }

         // Sau khi API gọi xong và đã có dữ liệu, ta có thể gọi `notifyListeners()`
         // Đảm bảo việc gọi notifyListeners() không xảy ra trong quá trình xây dựng widget
         WidgetsBinding.instance.addPostFrameCallback((_) {
           isLoadingWallpapers = false;
           notifyListeners();
         });
       } else {
         print('Error fetching wallpapers: ${response.statusCode}');
       }
     } catch (e) {
       print('Error fetching wallpapers: $e');
       WidgetsBinding.instance.addPostFrameCallback((_) {
         isLoadingWallpapers = false;
         notifyListeners();
       });
     }
   }

}

