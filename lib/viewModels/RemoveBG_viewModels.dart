import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class RemoveBgViewModel extends ChangeNotifier {
  Uint8List? _originalImage;
  Uint8List? _resultImage;
  bool _isLoading = false;

  Uint8List? get originalImage => _originalImage;
  Uint8List? get resultImage => _resultImage;
  bool get isLoading => _isLoading;

  final String _apiKey = "rzXR98ESFGAgR9C4bE96dAC8"; // API key remove.bg

  /// Chọn ảnh từ thư viện
  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null) {
      final file = File(result.files.single.path!);
      _originalImage = await file.readAsBytes();
      _resultImage = null;
      notifyListeners();
    }
  }

  /// Gọi API remove.bg để xoá nền
  Future<void> removeBackground() async {
    if (_originalImage == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse("https://api.remove.bg/v1.0/removebg"),
      );

      request.headers['X-Api-Key'] = _apiKey;

      // tạo file tạm từ bytes gốc
      final tempFile = File.fromRawPath(_originalImage!);
      request.files.add(await http.MultipartFile.fromBytes(
        'image_file',
        _originalImage!,
        filename: 'upload.png',
      ));

      request.fields['size'] = 'auto';

      final response = await request.send();
      if (response.statusCode == 200) {
        _resultImage = await response.stream.toBytes();
      } else {
        print("Remove.bg Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Lỗi: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveImageToGallary() async {
    if (_resultImage == null) return;

    // Xin quyền lưu ảnh cho Android 13+
    PermissionStatus status;
    if (Platform.isAndroid) {
      if (await Permission.photos.isGranted) {
        status = PermissionStatus.granted;
      } else {
        status = await Permission.photos.request();
      }
    } else {
      status = await Permission.storage.request();
    }

    if (!status.isGranted) {
      print("Không có quyền lưu ảnh");
      return;
    }




    final result = await ImageGallerySaverPlus.saveImage(
      _resultImage!,
      quality: 100,
      name: "removed_bg_${DateTime.now().millisecondsSinceEpoch}",
    );

    if (result['isSuccess'] == true) {
      print("Lưu thành công: ${result['filePath']}");
      _resultImage = null;
      _originalImage = null;
      notifyListeners();
    } else {
      print("Lưu thất bại");
    }
  }
}
