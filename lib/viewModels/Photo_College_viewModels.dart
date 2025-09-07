import 'dart:io';


import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'dart:typed_data';


class PhotoCollegeViewModels extends ChangeNotifier{
int selectedindex=1;
String aspectRatio= "1:1";
final ImagePicker imagePicker=ImagePicker();
List<Image?> image = List<Image?>.filled(4, null, growable: true);
double borderRadius = 0;
double spacing = 0;
double borderWidth = 0;


final GlobalKey collegeKey=GlobalKey();


void selectedLayout(int index){
  selectedindex=index;
  notifyListeners();
}
Future<void> pickImage() async{

  final List<XFile>? _pick= await imagePicker.pickMultiImage();
  if(_pick!=null){
    image=_pick.map((xFile)=>Image.file(File(xFile.path),fit: BoxFit.cover)).toList();
    notifyListeners();
  }
}

// --- Chỉnh bo góc ---
void changeBorderRadius(double value) {
  borderRadius = value;
  notifyListeners();
}

// --- Chỉnh khoảng cách ---
void changeSpacing(double value) {
  spacing = value;
  notifyListeners();
}

// --- Chỉnh độ dày viền ---
void changeBorderWidth(double value) {
  borderWidth = value;
  notifyListeners();
}

// --- Chỉnh aspect ratio ---
void changeAspectRatio(String ratio) {
  aspectRatio = ratio;
  notifyListeners();
}
  Future<void> getFinalImage(BuildContext context) async {
    try {
      RenderRepaintBoundary? boundary = collegeKey.currentContext!.findRenderObject() as RenderRepaintBoundary?;
      ui.Image? image = await boundary?.toImage(pixelRatio: 3.0);

      ByteData byteData = (await image?.toByteData(format: ui.ImageByteFormat.png)) as ByteData;
      Uint8List uint8list = byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes);

      final result = await ImageGallerySaverPlus.saveImage(uint8list, quality: 100);

      // Nếu lưu thành công
      if (result['isSuccess'] == true || result['filePath'] != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ghép ảnh thành công!')),
        );
        Navigator.pop(context); // Quay lại màn hình trước
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lưu ảnh thất bại!')),
        );
      }

    } catch (e) {
      print('Lỗi khi lưu ảnh: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã xảy ra lỗi khi lưu ảnh')),
      );
    }
  }



}