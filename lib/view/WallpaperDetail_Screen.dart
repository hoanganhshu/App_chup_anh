import 'package:app_chup_anh/viewModels/Wallpaper_viewModels.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:app_chup_anh/viewModels/Wallpaper_viewModels.dart';
import 'package:provider/provider.dart';

class WallpaperDetailScreen extends StatelessWidget {
  final String imageUrl;
  const WallpaperDetailScreen({super.key, required this.imageUrl});


  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<WallpaperViewModel>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: ()=>Navigator.pop(context),),
        title: const Text("Chi tiết Wallpaper"),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: tải về ảnh
                    vm.downloadImage(imageUrl, context);
                  },
                  icon: const Icon(Icons.download),
                  label: const Text("Tải về"),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: đặt làm nền
                    vm.setWallpaperFromUrl(imageUrl);
                  },
                  icon: const Icon(Icons.wallpaper),
                  label: const Text("Đặt làm nền"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
