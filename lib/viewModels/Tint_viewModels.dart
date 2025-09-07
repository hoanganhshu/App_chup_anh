import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

class TintViewModel extends ChangeNotifier {
  final img.Image originalImage;
  img.Image previewImage;
  Color selectedColor = Colors.red;
  double tintStrength = 0.5;


  TintViewModel(this.originalImage)
      : previewImage = img.copyResize(originalImage, width: 300);

  // preview nhỏ

  Uint8List get previewBytes => Uint8List.fromList(img.encodeJpg(previewImage));

  void setColor(Color color) {
    selectedColor = color;
    applyTint();
  }

  void setStrength(double value) {
    tintStrength = value;
    applyTint();
  }

  void applyTint() {
    previewImage = img.copyResize(originalImage, width: 300);
    int tintR = selectedColor.red;
    int tintG = selectedColor.green;
    int tintB = selectedColor.blue;

    for (int y = 0; y < previewImage.height; y++) {
      for (int x = 0; x < previewImage.width; x++) {
        final pixel = previewImage.getPixelSafe(x, y);
        final r = pixel.r;
        final g = pixel.g;
        final b = pixel.b;
        final a = pixel.a;

        int newR = (r + ((tintR - r) * tintStrength)).clamp(0, 255).toInt();
        int newG = (g + ((tintG - g) * tintStrength)).clamp(0, 255).toInt();
        int newB = (b + ((tintB - b) * tintStrength)).clamp(0, 255).toInt();

        previewImage.setPixelRgba(x, y, newR, newG, newB, a);
      }
    }

    notifyListeners();
  }

  Future<Uint8List> exportFinalImage() async {
    // Dùng ảnh gốc để giữ nguyên kích thước
    img.Image finalImage = img.copyResize(
      originalImage,
      width: originalImage.width,
      height: originalImage.height,
    );

    int tintR = selectedColor.red;
    int tintG = selectedColor.green;
    int tintB = selectedColor.blue;

    for (int y = 0; y < finalImage.height; y++) {
      for (int x = 0; x < finalImage.width; x++) {
        final pixel = originalImage.getPixelSafe(x, y); // LẤY TỪ ẢNH GỐC
        final r = pixel.r;
        final g = pixel.g;
        final b = pixel.b;
        final a = pixel.a;

        int newR = (r + ((tintR - r) * tintStrength)).toInt().clamp(0, 255);
        int newG = (g + ((tintG - g) * tintStrength)).toInt().clamp(0, 255);
        int newB = (b + ((tintB - b) * tintStrength)).toInt().clamp(0, 255);

        finalImage.setPixelRgba(x, y, newR, newG, newB, a);
      }
    }

    return Uint8List.fromList(img.encodeJpg(finalImage));
  }
}