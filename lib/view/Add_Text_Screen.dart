import 'dart:typed_data';

import 'package:app_chup_anh/viewModels/add_Text_viewModels.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image/image.dart' as img;
class AddTextScreen extends StatelessWidget {
  final Uint8List imageBytes;
  final img.Image decodedImage;

  const AddTextScreen({
    Key? key,
    required this.imageBytes,
    required this.decodedImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AddTextViewModel(decodedImage),
      child: Consumer<AddTextViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("Add Text"),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.color_lens),
                  onPressed: vm.toggleColorPicker,
                ),
                IconButton(
                  icon: const Icon(Icons.font_download),
                  onPressed: vm.toggleFontPicker,
                ),
                IconButton(
                  onPressed: () async {
                    // Lấy ảnh đã chỉnh sửa từ ViewModel
                    final finalImage = await vm.getFinalImage();
                    Navigator.pop(context, finalImage);  // Trả ảnh đã chỉnh sửa về màn hình trước
                  },
                  icon: Icon(Icons.check),
                ),
              ],
            ),
            body: GestureDetector(
              onTapUp: (details) {
                // Lấy vị trí click và cập nhật vị trí của text
                final position = details.localPosition;
                vm.updatePosition(Offset(position.dx, position.dy));
              },
              child: Stack(
                children: [
                  // Hiển thị ảnh
                  Positioned.fill(
                    child: Image.memory(
                      vm.previewBytes,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Chỉnh sửa chữ (khi click vào vị trí thì xuất hiện TextField)
                  Positioned(
                    left: vm.position.dx,
                    top: vm.position.dy,
                    child: GestureDetector(
                      onPanUpdate: (details) {
                        vm.updatePosition(vm.position + details.delta);  // Di chuyển vị trí text
                      },
                      child: Container(
                        width: 200,  // Cho phép người dùng chỉnh sửa cỡ chữ dễ hơn
                        child: TextField(
                          controller: vm.textController,  // Sử dụng controller từ ViewModel
                          style: TextStyle(
                            color: vm.textColor,
                            fontSize: vm.textSize,
                            fontFamily: vm.fontFamily,
                          ),
                          onChanged: (newText) {
                            vm.updateText(newText);  // Cập nhật text khi người dùng gõ
                          },
                          decoration: InputDecoration(
                            border: InputBorder.none,  // Bỏ border
                            hintText: 'Enter text...',
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Thanh điều chỉnh (cỡ chữ hoặc độ đậm)
                  Positioned(
                    right: 10,
                    top: 80,
                    bottom: 80,
                    child: RotatedBox(
                      quarterTurns: 3,
                      child: Slider(
                        value: vm.isChoosingFont ? vm.textSize : vm.textOpacity,
                        min: vm.isChoosingFont ? 10 : 0.0,
                        max: vm.isChoosingFont ? 64 : 1.0,
                        onChanged: (value) {
                          if (vm.isChoosingFont) {
                            vm.updateTextSize(value);
                          } else {
                            vm.updateOpacity(value);
                          }
                        },
                      ),
                    ),
                  ),
                  // Dòng chọn màu hoặc chọn font phía dưới
                  if (vm.isChoosingColor)
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          children: [
                            for (final color in [
                              Colors.white,
                              Colors.black,
                              Colors.red,
                              Colors.blue,
                              Colors.green,
                              Colors.yellow,
                              Colors.purple,
                              Colors.orange,
                            ])
                              GestureDetector(
                                onTap: () => vm.updateColor(color),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  decoration: BoxDecoration(
                                    color: color,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.black),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  if (vm.isChoosingFont)
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          children: [
                            for (final font in [
                              'Roboto',
                              'Lobster',
                              'Pacifico',
                              'Anton',
                              'IndieFlower',
                            ])
                              GestureDetector(
                                onTap: () => vm.updateFont(font),
                                child: Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  child: Text(
                                    'Aa',
                                    style: TextStyle(
                                      fontFamily: font,
                                      fontSize: 28,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}






