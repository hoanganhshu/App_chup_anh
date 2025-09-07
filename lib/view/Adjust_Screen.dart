import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image/image.dart' as img;
import 'package:app_chup_anh/viewModels/adjust_viewModels.dart';

class AdjustPhotoScreen extends StatelessWidget {


  final Uint8List imageBytes;
  final img.Image decodedImage;



  const AdjustPhotoScreen({
    Key? key,
    required this.imageBytes,
    required this.decodedImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AdjustPhotoViewModel(decodedImage),
      child: Consumer<AdjustPhotoViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("Adjust"),
              leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: ()=>Navigator.pop(context),),
              actions: [
                IconButton(
                  icon: const Icon(Icons.check),
                  onPressed: () async {
                    final finalImage = await vm.getFinalImage();
                    Navigator.pop(context, finalImage);
                  },
                ),
              ],
            ),
            body: Column(
              children: [
                Expanded(
                  child: Center(child: Image.memory(
                    vm.previewBytes,
                    gaplessPlayback: true,
                  )
                  ),
                ),
                _buildSlider("Brightness", context.watch<AdjustPhotoViewModel>().brightness, -1, 1, context.watch<AdjustPhotoViewModel>().updateBrightness),
                _buildSlider("Contrast", context.watch<AdjustPhotoViewModel>().contrast, 0.5, 2.0, context.watch<AdjustPhotoViewModel>().updateContrast),
                _buildSlider("Saturation", context.watch<AdjustPhotoViewModel>().saturation, 0.0, 2.0, context.watch<AdjustPhotoViewModel>().updateSaturation),
                _buildSlider("Hue", context.watch<AdjustPhotoViewModel>().hue, -1.0, 1.0, context.watch<AdjustPhotoViewModel>().updateHue),
                _buildSlider("Sepia", context.watch<AdjustPhotoViewModel>().sepia, 0.0, 1.0, context.watch<AdjustPhotoViewModel>().updateSepia),
                _buildSlider("Grayscale", context.watch<AdjustPhotoViewModel>().grayscale, 0.0, 1.0, context.watch<AdjustPhotoViewModel>().updateGrayscale),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSlider(
      String label,
      double value,
      double min,
      double max,
      ValueChanged<double> onChanged,
      ) {
    return Row(
      children: [
        SizedBox(width: 80, child: Text(label, style: const TextStyle(color: Colors.black))),
        Expanded(
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
            activeColor: Colors.red,
          ),
        ),
      ],
    );
  }
}
