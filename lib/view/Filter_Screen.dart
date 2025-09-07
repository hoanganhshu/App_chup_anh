import 'dart:typed_data';
import 'dart:ui' ;

import 'package:app_chup_anh/viewModels/Edit_Photo_viewModels.dart';
import 'package:app_chup_anh/viewModels/Filter_viewModels.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart';
import 'package:provider/provider.dart';



class FilterScreen extends StatefulWidget{
  final Uint8List imageBytes;
  final img.Image decodedImage;



  const FilterScreen({
    Key? key,
    required this.imageBytes,
    required this.decodedImage,
  }) : super(key: key);



  State<FilterScreen> createState()=>filterScreenState();}

class filterScreenState extends State<FilterScreen> {


  @override
  Widget build(BuildContext context) {
    final editvm = Provider.of<EditphotoViewModels>(context);
    img.Image image = editvm.image as img.Image;
    // TODO: implement build
    return ChangeNotifierProvider(create: (_) => FilterviewModels(image),
        child: Consumer<FilterviewModels>(builder: (context, vm, _) =>
            Scaffold(
              appBar: AppBar(title: Text('Filter'),
                leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: ()=>Navigator.pop(context),),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.check),
                    onPressed: () async {
                      final finalImage = await vm.getFinalImage();
                      Navigator.pop(context, finalImage);
                    },
                  ),
                ],),
              body: Column(children: [
                Expanded(child: Center(child: Image.memory(vm.previewBytes))),
                const SizedBox(height: 30,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      _buildSlider("Vignette", vm.vignette, vm.updateVignette),
                      _buildSlider("HDR", vm.hdr, vm.updateHDR),
                      _buildSlider("Dehaze", vm.dehaze, vm.updateDehaze),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _buildFilterSelector(vm),


              ]),


            ),));
  }

  Widget _buildSlider(String label, double value, Function(double) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        Slider(
          value: value,
          min: 0,
          max: 1,
          divisions: 10,
          label: value.toStringAsFixed(1),
          onChanged: (v) => onChanged(v),
        ),
      ],
    );
  }

  Widget _buildFilterSelector(FilterviewModels vm) {
    final filters = ['none', 'purple', 'yellow', 'cyan', 'bw'];
    return SizedBox(height: 80,
      child: ListView.builder(scrollDirection: Axis.horizontal,
          itemCount: filters.length,
          itemBuilder: (_, i) {
            final filter = filters[i];
            return GestureDetector(onTap: () => vm.setFilter(filter),
              child: Container(width: 80,
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    border: vm.selectedFilter == filter ? Border.all(
                        color: Colors.green) : null),),);
          }),);
  }
}
