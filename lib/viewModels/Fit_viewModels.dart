import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;


class FitRatio {
  final String label;
  final double widthFactor;
  final double heightFactor;


  FitRatio(this.label, this.widthFactor, this.heightFactor);
}

class FitViewModel extends ChangeNotifier {
  FitRatio? selectedRatio;
  final List<FitRatio> ratios = [
    FitRatio('1:1', 1, 1),
    FitRatio('2:1', 2, 1),
    FitRatio('1:2', 1, 2),
    FitRatio('4:3', 4, 3),
    FitRatio('3:4', 3, 4),
    FitRatio('16:9', 16, 9),
  ];

  late img.Image originalImage;
  late img.Image previewImage;

  // Constructor
  FitViewModel(this.originalImage) : previewImage = img.copyResize(originalImage, width: 300);

  // Chuyển đổi previewImage thành Uint8List
  Uint8List get previewBytes => Uint8List.fromList(img.encodeJpg(previewImage));

  // Phương thức để tải ảnh
  void loadImage(Uint8List bytes) {
    originalImage = img.decodeImage(bytes)!;
    previewImage = img.copyResize(originalImage, width: 300);  // Resize ảnh theo yêu cầu
    notifyListeners();
  }

  // Áp dụng tỷ lệ
  void applyRatio(FitRatio ratio) {
    selectedRatio = ratio;
    final width = originalImage.width;
    final height = originalImage.height;

    double targetAspect = ratio.widthFactor / ratio.heightFactor;
    double originalAspect = width / height.toDouble();

    int cropWidth, cropHeight;

    if (originalAspect > targetAspect) {
      cropHeight = height;
      cropWidth = (height * targetAspect).toInt();
    } else {
      cropWidth = width;
      cropHeight = (width / targetAspect).toInt();
    }

    int cropX = ((width - cropWidth) / 2).round();
    int cropY = ((height - cropHeight) / 2).round();

    // Cắt ảnh theo tỷ lệ
    final cropped = img.copyCrop(originalImage, x: cropX, y: cropY, width: cropWidth, height: cropHeight);
    previewImage = img.copyResize(cropped, width: 300);  // Resize ảnh sau khi cắt
    notifyListeners();
  }

  // Lấy ảnh cuối cùng sau khi chỉnh sửa
  Uint8List getFinalImage() {
    if (selectedRatio == null) {
      throw Exception("No ratio selected!");
    }

    final width = originalImage.width;
    final height = originalImage.height;

    double targetAspect = selectedRatio!.widthFactor / selectedRatio!.heightFactor;
    double originalAspect = width / height.toDouble();

    int cropWidth, cropHeight;

    if (originalAspect > targetAspect) {
      cropHeight = height;
      cropWidth = (height * targetAspect).toInt();
    } else {
      cropWidth = width;
      cropHeight = (width / targetAspect).toInt();
    }

    int cropX = ((width - cropWidth) / 2).round();
    int cropY = ((height - cropHeight) / 2).round();

    // Cắt ảnh theo tỷ lệ
    final cropped = img.copyCrop(originalImage, x: cropX, y: cropY, width: cropWidth, height: cropHeight);

    // Trả về ảnh cuối cùng dưới dạng Uint8List
    return Uint8List.fromList(img.encodeJpg(cropped));
  }
}


