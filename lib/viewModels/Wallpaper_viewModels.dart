import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';

class WallpaperViewModel extends ChangeNotifier {
  bool isDownloading = false;
  bool isSettingWallpaper = false;

  Future<void> downloadImage(String url, BuildContext context) async {
    try {
      isDownloading = true;
      notifyListeners();

      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final Uint8List bytes = response.bodyBytes;
        final result = await ImageGallerySaverPlus.saveImage(
          bytes,
          quality: 100,
          name: "wallpaper_${DateTime.now().millisecondsSinceEpoch}",
        );

        if (result['isSuccess'] == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Tải ảnh thành công!")),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Tải ảnh thất bại!")),
          );
        }
      }
    } catch (e) {
      debugPrint("Download error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Có lỗi khi tải ảnh")),
      );
    } finally {
      isDownloading = false;
      notifyListeners();
    }
  }

  Future<void> setWallpaperFromUrl(String imageUrl) async {
    try {
      // 1. Tải ảnh về
      final response = await http.get(Uri.parse(imageUrl));
      final bytes = response.bodyBytes;

      // 2. Lưu vào file tạm
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/wallpaper.jpg');
      await file.writeAsBytes(bytes);

      // 3. Đặt hình nền
      await WallpaperManagerFlutter()
          .setWallpaper(file, WallpaperManagerFlutter.homeScreen);

      print("✅ Đặt wallpaper thành công!");
    } catch (e) {
      print("❌ Lỗi khi đặt wallpaper: $e");
    }
  }
}
