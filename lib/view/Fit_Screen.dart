import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image/image.dart' as img;
import 'package:app_chup_anh/viewModels/Fit_viewModels.dart';

class FitScreen extends StatelessWidget {
  final Uint8List imageBytes;
  final img.Image decodedImage;

  const FitScreen({
    Key? key,
    required this.imageBytes,
    required this.decodedImage,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(create: (_)=>FitViewModel(decodedImage),
      child: Consumer<FitViewModel>(builder: (context,vm,_){
       return Scaffold(
      appBar: AppBar(
        title: const Text('Fit'),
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
          // Preview image
          Expanded(child: Center(child: Image.memory(vm.previewBytes))),

          // Ratio buttons
          Container(
            color: Colors.blueGrey[900],
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: vm.ratios.map((ratio) {
                return GestureDetector(
                  onTap: () => vm.applyRatio(ratio),
                  child: Column(
                    children: [
                      Icon(Icons.aspect_ratio, color: Colors.white),
                      const SizedBox(height: 4),
                      Text(
                        ratio.label,
                        style: const TextStyle(color: Colors.white),
                      ),

                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );}));
  }
}
