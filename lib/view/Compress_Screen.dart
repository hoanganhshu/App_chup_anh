import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';

class CompressImageScreen extends StatefulWidget {
  const CompressImageScreen({Key? key}) : super(key: key);

  @override
  State<CompressImageScreen> createState() => _CompressImageScreenState();
}

class _CompressImageScreenState extends State<CompressImageScreen> {
  File? _originalImage;
  Uint8List? _compressedImageBytes;
  int _quality = 80;
  String _format = "jpg";

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _originalImage = File(pickedFile.path);
        _compressedImageBytes = null; // reset
      });
    }
  }

  Future<void> _compressImage() async {
    if (_originalImage == null) return;

    final result = await FlutterImageCompress.compressWithFile(
      _originalImage!.path,
      quality: _quality,
      format: _format == "png"
          ? CompressFormat.png
          : _format == "webp"
          ? CompressFormat.webp
          : CompressFormat.jpeg,
    );

    if (result != null) {
      setState(() {
        _compressedImageBytes = Uint8List.fromList(result);
      });
    }
  }

  Future<void> _saveImage() async {
    if (_compressedImageBytes != null) {
      await ImageGallerySaverPlus.saveImage(_compressedImageBytes!,
          quality: 100,
          name: "compressed_image_${DateTime.now().millisecondsSinceEpoch}");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ảnh đã lưu vào thư viện")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Compress Image"),
        leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: ()=>Navigator.pop(context),),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveImage,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.photo_library),
              label: const Text("Chọn ảnh"),
            ),
            const SizedBox(height: 12),
            if (_originalImage != null) ...[
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          const Text("Before"),
                          Expanded(child: Image.file(_originalImage!)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          const Text("After"),
                          Expanded(
                            child: _compressedImageBytes != null
                                ? Image.memory(_compressedImageBytes!)
                                : const Center(child: Text("Chưa nén")),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Text("Chất lượng"),
                  Expanded(
                    child: Slider(
                      value: _quality.toDouble(),
                      min: 10,
                      max: 100,
                      divisions: 9,
                      label: "$_quality%",
                      onChanged: (value) {
                        setState(() {
                          _quality = value.toInt();
                        });
                        _compressImage();
                      },
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Text("Định dạng"),
                  const SizedBox(width: 10),
                  DropdownButton<String>(
                    value: _format,
                    items: const [
                      DropdownMenuItem(value: "jpg", child: Text("JPG")),
                      DropdownMenuItem(value: "png", child: Text("PNG")),
                      DropdownMenuItem(value: "webp", child: Text("WEBP")),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _format = value;
                        });
                        _compressImage();
                      }
                    },
                  ),
                ],
              ),
            ]
          ],
        ),
      ),
    );
  }
}
