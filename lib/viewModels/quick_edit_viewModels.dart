import 'package:flutter/material.dart';
import 'package:camera/camera.dart';


class QuickEditViewModels extends ChangeNotifier{
CameraController? _controller;
late List<CameraDescription> _cameras;
bool isReady=false;
bool _isFlashOn=false;
double _currentZoom=1.0;
int _selectedCameraIndex = 0;
CameraController? get controller => _controller;
double get currentZoom => _currentZoom;
bool get isFlashOn => _isFlashOn;

Future<void> initCamera() async{
  _cameras= await availableCameras();
  if(_cameras!=null&&_cameras!.isNotEmpty){
    _controller=CameraController(_cameras.first, ResolutionPreset.max);
    await controller!.initialize();
    isReady = true;
    notifyListeners();
  }

}
void disposeCamera() {
  controller?.dispose();
}
Future<XFile?> takePicture() async {
  if (controller == null || !controller!.value.isInitialized) return null;
  return await controller!.takePicture();
}
Future<void> setupCamera(int index) async {
  controller?.dispose(); // Xoá controller cũ
  _controller = CameraController(_cameras![index], ResolutionPreset.high);
  await controller!.initialize();
}
Future<void> switchCamera() async{
  isReady = false;
  notifyListeners();

  _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras!.length;
  await setupCamera(_selectedCameraIndex);

  isReady = true;
  notifyListeners();

}
Future<void> toggleFlash() async{
  _isFlashOn=!isFlashOn;
  if(controller!=null){
     await controller?.setFlashMode(isFlashOn?FlashMode.torch :FlashMode.off);
     notifyListeners();
  }
}
Future<void> handleZoom(double zoom) async {
  if (controller == null) return;

  final maxZoom = await controller!.getMaxZoomLevel();
  final minZoom = await controller!.getMinZoomLevel();

  _currentZoom = zoom.clamp(minZoom, maxZoom);
  await controller!.setZoomLevel(currentZoom);
  notifyListeners();
}


}