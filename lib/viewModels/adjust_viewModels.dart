import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

class AdjustPhotoViewModel extends ChangeNotifier {
  img.Image originalImage;
  img.Image previewImage;

  double brightness = 0.0;
  double contrast = 1.0;
  double saturation = 1.0;
  double hue = 0.0;
  double sepia = 0.0;
  double grayscale = 0.0;

  AdjustPhotoViewModel(this.originalImage)
      : previewImage = img.copyResize(originalImage,width: 300);

  Uint8List get previewBytes {
    if (previewImage.width == 0 || previewImage.height == 0) {
      // Tránh crash, trả mảng rỗng hoặc placeholder
      return Uint8List(0);
    }
    return Uint8List.fromList(img.encodeJpg(previewImage));
  }

  void _applyAdjustments() {
    // Nếu ảnh gốc không hợp lệ thì không làm gì
    if (originalImage.width == 0 || originalImage.height == 0) return;

    previewImage = img.copyResize(originalImage,width: 300); // reset từ ảnh gốc

    if (grayscale > 0) {
      previewImage = img.grayscale(previewImage);
    }

    if (sepia > 0) {
      previewImage = img.sepia(previewImage, amount: (sepia * 100).toInt());
    }

    if (brightness != 0.0 || contrast != 1.0 || saturation != 1.0 || hue != 0.0) {
      previewImage = img.adjustColor(
        previewImage,
        brightness: brightness,
        contrast: contrast,
        saturation: saturation,
        hue: hue,
      );
    }

    notifyListeners();
  }


  void updateBrightness(double value) {
    brightness = value;
    _applyAdjustments();
  }

  void updateContrast(double value) {
    contrast = value;
    _applyAdjustments();
  }

  void updateSaturation(double value) {
    saturation = value;
    _applyAdjustments();
  }

  void updateHue(double value) {
    hue = value;
    _applyAdjustments();
  }

  void updateSepia(double value) {
    sepia = value;
    _applyAdjustments();
  }

  void updateGrayscale(double value) {
    grayscale = value;
    _applyAdjustments();
  }
  Uint8List getFinalImage(){




    previewImage = img.copyResize(originalImage,width: 300); // reset từ ảnh gốc

    if (grayscale > 0) {
      previewImage = img.grayscale(previewImage);
    }

    if (sepia > 0) {
      previewImage = img.sepia(previewImage, amount: (sepia * 100).toInt());
    }

    if (brightness != 0.0 || contrast != 1.0 || saturation != 1.0 || hue != 0.0) {
      previewImage = img.adjustColor(
        previewImage,
        brightness: brightness,
        contrast: contrast,
        saturation: saturation,
        hue: hue,
      );
    }

    return Uint8List.fromList(img.encodeJpg(previewImage));

  }



}
