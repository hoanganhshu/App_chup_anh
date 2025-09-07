import 'dart:math';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
import 'package:flutter/material.dart';
import 'dart:math';



class FilterviewModels extends ChangeNotifier{
  img.Image originalimage;
  img.Image previewimage;
  double vignette = 0.0;
  double hdr = 0.0;
  double dehaze = 0.0;

  // Current color filter: 'none', 'purple', etc.
  String selectedFilter = 'none';



  FilterviewModels(this.originalimage):previewimage=img.copyResize(originalimage,width: 300);
  Uint8List get previewBytes => Uint8List.fromList(img.encodeJpg(previewimage));
  void setFilter(String filter) {
    selectedFilter = filter;
    applyFilters();
  }

  void updateVignette(double v) {
    vignette = v;
    applyFilters();
  }

  void updateHDR(double h) {
    hdr = h;
    applyFilters();
  }

  void updateDehaze(double d) {
    dehaze = d;
    applyFilters();
  }


  void applyFilters(){
    img.Image temp=img.copyResize(originalimage,width: 300);
    if (vignette > 0) {
      temp = _applyVignette(temp, vignette);
    }
    if(hdr>0||dehaze>0){
      temp=img.adjustColor(temp,contrast: 1.0+hdr,saturation: 1.0+hdr,brightness: dehaze);
    }
    temp = _applyColorFilter(temp, selectedFilter);

    previewimage = temp;
    notifyListeners();
  }
  img.Image _applyColorFilter(img.Image image, String type) {
    switch (type) {
      case 'purple':
        return img.adjustColor(image, hue: 0.5);
      case 'yellow':
        return img.adjustColor(image, hue: -0.2);
      case 'cyan':
        return img.adjustColor(image, hue: 0.9);
      case 'bw':
        return img.grayscale(image);
      default:
        return image;
    }
  }
  img.Image _applyVignette(img.Image image, double amount) {
    final centerX = image.width / 2;
    final centerY = image.height / 2;
    final maxDistance = sqrt(centerX * centerX + centerY * centerY);

    for (int y = 0; y < image.height; y++) {
      for (int x = 0; x < image.width; x++) {
        final dx = centerX - x;
        final dy = centerY - y;
        final distance = sqrt(dx * dx + dy * dy);
        double darken = (distance / maxDistance) * amount;
        darken = darken.clamp(0.0, 1.0);

        final pixel = image.getPixel(x, y);
        final r = (pixel.r * (1 - darken)).clamp(0, 255).toInt();
        final g = (pixel.g * (1 - darken)).clamp(0, 255).toInt();
        final b = (pixel.b * (1 - darken)).clamp(0, 255).toInt();

        image.setPixelRgba(x, y, r, g, b, pixel.a); // giữ alpha gốc
      }
    }

    return image;
  }
  Uint8List getFinalImage(){
    img.Image temp=img.copyResize(originalimage,width: 300);
    if (vignette > 0) {
      temp = _applyVignette(temp, vignette);
    }
    if(hdr>0||dehaze>0){
      temp=img.adjustColor(temp,contrast: 1.0+hdr,saturation: 1.0+hdr,brightness: dehaze);
    }
    temp = _applyColorFilter(temp, selectedFilter);

    previewimage = temp;


      return Uint8List.fromList(img.encodeJpg(previewimage));


  }







}