import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_chup_anh/viewModels/RemoveBG_viewModels.dart';

class RemoveBgScreen extends StatelessWidget {
  const RemoveBgScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RemoveBgViewModel(),
      child: Consumer<RemoveBgViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            appBar: AppBar(title: const Text('Remove Background'),
              leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: ()=>Navigator.pop(context),),
              actions: [
                IconButton(
                  icon: const Icon(Icons.check),
                  onPressed: () async {
                     viewModel.saveImageToGallary();
                    Navigator.pop(context);
                  },
                ),
              ],),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (viewModel.originalImage != null) ...[
                    const Text("Ảnh gốc"),
                    Image.memory(viewModel.originalImage!, height: 150),
                  ],
                  const SizedBox(height: 20),
                  if (viewModel.resultImage != null) ...[
                    const Text("Ảnh đã xoá nền"),
                    Image.memory(viewModel.resultImage!, height: 150),
                  ],
                  if (viewModel.isLoading) ...[
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(),
                    ),
                  ],
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => viewModel.pickImage(),
                    child: const Text("Chọn ảnh"),
                  ),
                  ElevatedButton(
                    onPressed: viewModel.originalImage != null && !viewModel.isLoading
                        ? () => viewModel.removeBackground()
                        : null,
                    child: const Text("Xoá nền"),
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
