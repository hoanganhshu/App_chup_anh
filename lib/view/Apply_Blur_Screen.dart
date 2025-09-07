
import 'dart:typed_data';

import 'package:image/image.dart' as img;


import 'package:app_chup_anh/viewModels/Apply_Blur_viewModels.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_chup_anh/viewModels/Edit_Photo_viewModels.dart';




class ApplyBlurScreen extends StatefulWidget{

  final Uint8List imageBytes;
  final img.Image decodedImage;



  const ApplyBlurScreen({
    Key? key,
    required this.imageBytes,
    required this.decodedImage,
  }) : super(key: key);
  
  State<ApplyBlurScreen> createState()=> ApplyBlurScreenState();
}
class ApplyBlurScreenState extends State<ApplyBlurScreen>{


  @override
  Widget build(BuildContext context) {
    final editvm=Provider.of<EditphotoViewModels>(context,listen: false);
    final image = editvm.image;

    if (image == null) {
      return const Scaffold(
        body: Center(child: Text("No image loaded")),
      );
    }


    return ChangeNotifierProvider(create:(_)=>ApplyBlurviewModels(image),child: Consumer<ApplyBlurviewModels>(builder: (context,vm,_)=>
      Scaffold(appBar: AppBar(
      title: Text('Blur'),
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
      
    ),body: Column(
      children: [
        Expanded(child: Center(child: Image.memory(vm.previewBytes),),)
        ,Row(children: [
          SizedBox(width: 50,),
        const Text("X",style: TextStyle(color: Colors.green),),
        Slider(value: vm.blurX, onChanged: (val){vm.updateBlurX(val);},min: 0,max: 10,activeColor: Colors.red,)

      ]),
    Row(children: [
      SizedBox(width: 50,),
    const Text("Y",style: TextStyle(color: Colors.white),),
    Slider(value: vm.blurY, onChanged: (val){vm.updateBlurY(val);},min: 0,max: 10,activeColor: Colors.red,)

    ]),
    Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,
      children: [
        ...BlurEdgeMode.values.map((mode){
          return GestureDetector(
          onTap: ()=>vm.updateEdgeMode(mode),
          child: Text(mode.name[0].toUpperCase() + mode.name.substring(1),
          style: TextStyle(
          fontSize: 14,
          color: vm.blurEdgeMode == mode ? Colors.blue : Colors.white,
          ),),);
    }).toList(),

    ],)
    ]),)));
  }
}


