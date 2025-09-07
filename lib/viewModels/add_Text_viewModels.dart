import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

class AddTextViewModel extends ChangeNotifier {
  img.Image originalImage;
  img.Image previewImage;

  String _text = "";
  Color _textColor = Colors.white;
  double _textSize = 24;
  double _textOpacity = 0.5;
  String _fontFamily = 'Roboto';
  Offset _position = const Offset(100, 100);

  TextEditingController textController = TextEditingController();  // Khởi tạo controller

  bool _isChoosingColor = false;
  bool get isChoosingColor => _isChoosingColor;

  bool _isChoosingFont = false;
  bool get isChoosingFont => _isChoosingFont;

  String get text => _text;
  Color get textColor => _textColor.withOpacity(_textOpacity);
  double get textSize => _textSize;
  String get fontFamily => _fontFamily;
  Offset get position => _position;
  double get textOpacity => _textOpacity;

  AddTextViewModel(this.originalImage) : previewImage = img.copyResize(originalImage, width: 300);

  Uint8List get previewBytes => Uint8List.fromList(img.encodeJpg(previewImage));

  void updateText(String value) {
    _text = value;
    textController.text = value;  // Cập nhật text vào controller
    notifyListeners();
  }

  void updateColor(Color color) {
    _textColor = color;
    notifyListeners();
  }

  void updateOpacity(double value) {
    _textOpacity = value;
    notifyListeners();
  }

  void updateFont(String font) {
    _fontFamily = font;
    notifyListeners();
  }

  void updateTextSize(double size) {
    _textSize = size;
    notifyListeners();
  }

  void updatePosition(Offset newPos) {
    _position = newPos;
    notifyListeners();
  }

  void toggleColorPicker() {
    _isChoosingColor = true;
    _isChoosingFont = false;
    notifyListeners();
  }

  void toggleFontPicker() {
    _isChoosingFont = true;
    _isChoosingColor = false;
    notifyListeners();
  }

  void resetPickers() {
    _isChoosingColor = false;
    _isChoosingFont = false;
    notifyListeners();
  }

  Future<Uint8List> getFinalImage() async {

    img.drawString(
      previewImage,
      _text,
      font:img.arial24,  // Font mặc định có sẵn trong thư viện image
      x: _position.dx.toInt(),
      y: _position.dy.toInt(),
      color: img.ColorRgb8(
        _textColor.red,
        _textColor.green,
        _textColor.blue,
         // Sử dụng opacity cho màu chữ
      ),
    );

    // Lưu ảnh đã chỉnh sửa vào bộ nhớ tạm
    return Uint8List.fromList(img.encodeJpg(previewImage));
  }
}
