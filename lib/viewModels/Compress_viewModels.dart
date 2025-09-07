import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';

class CompressImageViewModel extends ChangeNotifier {
  File? originalImage;
  Uint8List? compressedImageBytes;
  int quality = 80;
  String format = "jpg";

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      originalImage = File(pickedFile.path);
      compressedImageBytes = null;
      notifyListeners();
    }
  }

  Future<void> compressImage() async {
    if (originalImage == null) return;

    final result = await FlutterImageCompress.compressWithFile(
      originalImage!.path,
      quality: quality,
      format: format == "png"
          ? CompressFormat.png
          : format == "webp"
          ? CompressFormat.webp
          : CompressFormat.jpeg,
    );

    if (result != null) {
      compressedImageBytes = Uint8List.fromList(result);
      notifyListeners();
    }
  }

  void changeQuality(int newQuality) {
    quality = newQuality;
    compressImage();
  }

  void changeFormat(String newFormat) {
    format = newFormat;
    compressImage();
  }

  Future<void> saveImage(BuildContext context) async {
    if (compressedImageBytes != null) {
      await ImageGallerySaverPlus.saveImage(
        compressedImageBytes!,
        quality: 100,
        name: "compressed_image_${DateTime.now().millisecondsSinceEpoch}",
      );
       Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ảnh đã lưu vào thư viện")),

      );
    }
  }
}
