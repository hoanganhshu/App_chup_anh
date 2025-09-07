import 'package:provider/provider.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:app_chup_anh/viewModels/quick_edit_viewModels.dart';

class QuickEditScreen extends StatefulWidget  {
  const QuickEditScreen({super.key});
  State<QuickEditScreen> createState()=> QuickEditScreenState();

}
class QuickEditScreenState extends State<QuickEditScreen>{
  late QuickEditViewModels vm;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    vm=QuickEditViewModels();
    vm.initCamera().then((_) {
      setState(() {}); // Rebuild khi camera đã sẵn sàng
    });

  }

  @override
  void dispose() {
    // TODO: implement dispose
    vm.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    if(vm.isReady==false||vm.controller==null){
      return Scaffold(body: Center(child: CircularProgressIndicator(),),);

    }
    return Scaffold(appBar:AppBar(title: Text('Quick Edit'),leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: ()=>Navigator.pop(context),),)
        ,body: Stack(
      children: [CameraPreview(vm.controller!),

      Positioned(right: 20,top: 80,child: RotatedBox(quarterTurns: 3,child: Slider(value: vm.currentZoom,min: 1,max:8,activeColor: Colors.white,inactiveColor: Colors.green, onChanged: vm.handleZoom),),),
      Positioned(bottom: 40,left: 30,right: 30,child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
        IconButton(
        icon: Icon(
          vm.isFlashOn ? Icons.flash_on : Icons.flash_off,
          color: Colors.white,
          size: 30,
        ),
        onPressed: vm.toggleFlash,
      ),

        // Nút chụp
        IconButton(
          icon: const Icon(Icons.camera_alt,
              size: 50, color: Colors.white),
          onPressed: vm.takePicture,
        ),

        // Nút chuyển camera
        IconButton(
          icon: const Icon(Icons.switch_camera,
              size: 30, color: Colors.white),
          onPressed: vm.switchCamera,
        ),],

    ),)]));
  }
}
