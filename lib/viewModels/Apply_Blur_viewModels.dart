import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:permission_handler/permission_handler.dart';



enum BlurEdgeMode { decal, clamp, mirror, repeated }


class ApplyBlurviewModels extends ChangeNotifier {
  img.Image originalImage;
  img.Image prviewImage;
  double _blurX = 0.0;
  double _blurY = 0.0;

  double get blurX => _blurX;
  double get blurY => _blurY;


  BlurEdgeMode blurEdgeMode=BlurEdgeMode.decal;

  ApplyBlurviewModels(this.originalImage):prviewImage=img.copyResize(originalImage,width: 300);

  Uint8List get previewBytes=> Uint8List.fromList(img.encodeJpg(prviewImage));


  void updateBlurX(double value){
    _blurX=value;
    _applyBlur();

  }
  void updateBlurY(double value){
    _blurY=value;
    _applyBlur();

  }

  void updateEdgeMode(mode){
    blurEdgeMode=mode;
    _applyBlur();

  }
  void _applyBlur(){

    //Tự thêm các chức năng xử lí ảnh làm mờ
    // Còn thiếu
    // Thêm sau 
    prviewImage=img.copyResize(originalImage,width: 300);
    if(blurX>0||blurY>0){
      final int strenght=((blurX+blurY)/2).round();
      prviewImage=img.gaussianBlur(prviewImage, radius: strenght);
    }
    notifyListeners();
  }
  Uint8List getFinalImage(){
    img.Image finalImage = img.copyResize(
      originalImage,
      width: originalImage.width,
      height: originalImage.height,
    );
    if(blurX>0||blurY>0){
      final int strenght=((blurX+blurY)/2).round();
      finalImage=img.gaussianBlur(prviewImage, radius: strenght);
    }
    return Uint8List.fromList(img.encodeJpg(finalImage));

  }

}