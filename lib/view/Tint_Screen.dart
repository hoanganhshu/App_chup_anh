import 'dart:ui' show Color;

import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

import 'package:provider/provider.dart';
import 'dart:typed_data';
import 'package:app_chup_anh/viewModels/Tint_viewModels.dart';

class TintScreen extends StatelessWidget {
  final Uint8List imageBytes;
  final img.Image decodedImage;



  const TintScreen({
    Key? key,
    required this.imageBytes,
    required this.decodedImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TintViewModel(decodedImage),
      child: Consumer<TintViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("Tint"),
              leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: ()=>Navigator.pop(context),),
              actions: [
                IconButton(
                  icon: const Icon(Icons.check),
                  onPressed: () async {
                    final finalImage = await vm.exportFinalImage();
                    Navigator.pop(context, finalImage);
                  },
                ),
              ],
            ),
            body: Column(
              children: [
                Expanded(
                  child: Center(
                    child:  Image.memory(vm.previewBytes),
                  ),
                ),
                Slider(
                  min: 0,
                  max: 1,
                  value: vm.tintStrength,
                  onChanged: vm.setStrength,
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Colors.orange,
                      Colors.green,
                      Colors.yellow,
                      Colors.blue,
                      Colors.pink,
                      Colors.red,
                      Colors.purple,
                    ].map((color) {
                      return GestureDetector(
                        onTap: () => vm.setColor(color),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: vm.selectedColor == color ? Colors.white : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
