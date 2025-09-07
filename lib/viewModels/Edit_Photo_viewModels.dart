import 'dart:io';
import 'dart:typed_data';
import 'dart:async';
import 'dart:ui' as ui;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class EditphotoViewModels extends ChangeNotifier {
  img.Image? _editimage;
  ui.Image? _decodedImage; // ảnh dạng Flutter UI

  img.Image? get image => _editimage;

  ui.Image? get decodedImage => _decodedImage;

  // Chuyển _editimage sang ui.Image để truyền qua màn khác
  Future<void> _convertToUiImage() async {
    if (_editimage == null) return;
    final completer = Completer<ui.Image>();
    final bytes = Uint8List.fromList(img.encodePng(_editimage!));
    ui.decodeImageFromList(bytes, (ui.Image img) {
      completer.complete(img);
    });
    _decodedImage = await completer.future;
  }

  Future<void> saveImageToGallary() async {
    if (_editimage == null) return;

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

    // Nếu đến đây là đã có quyền
    final jpg = img.encodeJpg(_editimage!);
    final result = await ImageGallerySaverPlus.saveImage(
      Uint8List.fromList(jpg),
      quality: 100,
    );

    if (result['isSuccess'] == true) {
      print("Lưu thành công: ${result['filePath']}");
      _editimage = null;
      _decodedImage = null;
      notifyListeners();
    } else {
      print("Lưu thất bại");
    }
  }

  Future<bool> requestPhotoPermission() async {
    if (await Permission.photos.isGranted) {
      return true;
    }

    final status = await Permission.photos.request();
    if (status.isGranted) {
      return true;
    }

    // Nếu vẫn không được
    return false;
  }


  Uint8List? get imageBytes {
    if (_editimage == null) return null;
    return Uint8List.fromList(img.encodeJpg(_editimage!));
  }

  Future<void> pickImageFromGallery() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null) {
      final imagePath = result.files.single.path;
      final bytes = await File(imagePath!).readAsBytes();
      _editimage = img.decodeImage(bytes);
      await _convertToUiImage(); // chuyển sang ui.Image
      notifyListeners();
    }
  }


  void pickImage(BuildContext context) {
    Navigator.of(context).pushNamed('/PickImage');
  }

  Future<void> text(BuildContext context) async {
    if (imageBytes != null) {
      final img.Image decodedImg = img.decodeImage(imageBytes!)!;

      // Mở TintScreen và đợi ảnh đã chỉnh sửa trả về
      final result = await Navigator.of(context).pushNamed(
        '/Text',
        arguments: {
          'imageBytes': imageBytes,
          'decodedImage': decodedImg,
        },
      );

      // Nếu có ảnh trả về thì cập nhật lại state
      if (result != null && result is Uint8List) {
        _editimage = img.decodeImage(result);
        notifyListeners();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Chưa có ảnh để chỉnh tint")),
      );
    }
  }

  Future<void> tint(BuildContext context) async {
    if (imageBytes != null) {
      final img.Image decodedImg = img.decodeImage(imageBytes!)!;

      // Mở TintScreen và đợi ảnh đã chỉnh sửa trả về
      final result = await Navigator.of(context).pushNamed(
        '/Tint',
        arguments: {
          'imageBytes': imageBytes,
          'decodedImage': decodedImg,
        },
      );

      // Nếu có ảnh trả về thì cập nhật lại state
      if (result != null && result is Uint8List) {
        _editimage = img.decodeImage(result);
        notifyListeners();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Chưa có ảnh để chỉnh tint")),
      );
    }
  }
  Future<void> addText(BuildContext context) async {
    if (imageBytes != null) {
      final img.Image decodedImg = img.decodeImage(imageBytes!)!;

      // Mở TintScreen và đợi ảnh đã chỉnh sửa trả về
      final result = await Navigator.of(context).pushNamed(
        '/AddText',
        arguments: {
          'imageBytes': imageBytes,
          'decodedImage': decodedImg,
        },
      );

      // Nếu có ảnh trả về thì cập nhật lại state
      if (result != null && result is Uint8List) {
        _editimage = img.decodeImage(result);
        notifyListeners();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Chưa có ảnh để chỉnh tint")),
      );
    }
  }

  Future<void> applyBlur(BuildContext context) async {
    if (imageBytes != null) {
      final img.Image decodedImg = img.decodeImage(imageBytes!)!;

      final result = await Navigator.of(context).pushNamed(
        '/ApplyBlur',
        arguments: {
          'imageBytes': imageBytes,
          'decodedImage': decodedImg,
        },
      );

      // Nếu có ảnh trả về thì cập nhật lại state
      if (result != null && result is Uint8List) {
        _editimage = img.decodeImage(result);
        notifyListeners();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Chưa có ảnh để chỉnh tint")),
      );
    }
  }

  Future<void> adjust(BuildContext context) async {
    if (imageBytes != null) {
      final img.Image decodedImg = img.decodeImage(imageBytes!)!;


      final result = await Navigator.of(context).pushNamed(
        '/Adjust',
        arguments: {
          'imageBytes': imageBytes,
          'decodedImage': decodedImg,
        },
      );

      // Nếu có ảnh trả về thì cập nhật lại state
      if (result != null && result is Uint8List) {
        _editimage = img.decodeImage(result);
        notifyListeners();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Chưa có ảnh để chỉnh tint")),
      );
    }
  }

  Future<void> filter(BuildContext context) async {
    if (imageBytes != null) {
      final img.Image decodedImg = img.decodeImage(imageBytes!)!;

      final result = await Navigator.of(context).pushNamed(
        '/Filter',
        arguments: {
          'imageBytes': imageBytes,
          'decodedImage': decodedImg,
        },
      );

      // Nếu có ảnh trả về thì cập nhật lại state
      if (result != null && result is Uint8List) {
        _editimage = img.decodeImage(result);
        notifyListeners();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Chưa có ảnh để chỉnh tint")),
      );
    }
  }
  Future<void> fit(BuildContext context) async {
    if (imageBytes != null) {
      final img.Image decodedImg = img.decodeImage(imageBytes!)!;

      final result = await Navigator.of(context).pushNamed(
        '/Fit',
        arguments: {
          'imageBytes': imageBytes,
          'decodedImage': decodedImg,
        },
      );

      // Nếu có ảnh trả về thì cập nhật lại state
      if (result != null && result is Uint8List) {
        _editimage = img.decodeImage(result);
        notifyListeners();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Chưa có ảnh để chỉnh tint")),
      );
    }
  }

}