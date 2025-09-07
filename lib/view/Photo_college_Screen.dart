import 'package:app_chup_anh/viewModels/Photo_College_viewModels.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PhotoCollegeScreen extends StatefulWidget {
  const PhotoCollegeScreen({super.key});

  @override
  State<PhotoCollegeScreen> createState() => PhotoCollegeScreenState();
}

class PhotoCollegeScreenState extends State<PhotoCollegeScreen> {
  late PhotoCollegeViewModels vm;

  final List<String> aspectRatios = ['1:1', '4:3', '16:9'];

  @override
  Widget build(BuildContext context) {
    vm = Provider.of<PhotoCollegeViewModels>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Photo College'),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        actions: [
          IconButton(
            onPressed: ()=>vm.getFinalImage(context),
            icon: const Icon(Icons.check),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              RepaintBoundary(
                key: vm.collegeKey,
                child: AspectRatio(
                  aspectRatio: getAspectRatio(vm.aspectRatio),
                  child: Container(
                    width: double.infinity,
                    color: Colors.white,
                    child: AnimatedBuilder(
                      animation: vm,
                      builder: (context, _) {
                        return _getLayout(vm.selectedindex, vm.image);
                      },
                    ),
                  ),
                ),

              ),

              const SizedBox(height: 10),
              _buildLayoutSelector(),

              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: vm.pickImage,
                icon: const Icon(Icons.add_photo_alternate),
                label: const Text("Thêm ảnh"),
              ),

              const SizedBox(height: 40),
              _buildSlider(
                title: "Bo góc",
                value: vm.borderRadius,
                min: 0,
                max: 30,
                onChanged: vm.changeBorderRadius,
              ),
              _buildSlider(
                title: "Khoảng cách",
                value: vm.spacing,
                min: 0,
                max: 20,
                onChanged: vm.changeSpacing,
              ),
              _buildSlider(
                title: "Độ dày viền",
                value: vm.borderWidth,
                min: 0,
                max: 10,
                onChanged: vm.changeBorderWidth,
              ),

              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Aspect Ratio'),
                  const SizedBox(width: 10),
                  DropdownButton<String>(
                    value: vm.aspectRatio,
                    items: aspectRatios.map((r) {
                      return DropdownMenuItem(value: r, child: Text(r));
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        vm.changeAspectRatio(value);
                      }
                    },
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }


  double getAspectRatio(String ratio) {
    switch (ratio) {
      case '4:3':
        return 4 / 3;
      case '16:9':
        return 16 / 9;
      case '1:1':
      default:
        return 1;
    }
  }
  Widget _buildLayoutSelector() {
    return Container(width:double.infinity,height:70,child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        return IconButton(
          onPressed: () {
            vm.selectedLayout(index + 1);
          },
          icon: Image.asset('assets/Icons_Layout/layout_${index + 1}.png'),
        );
      }),
    ));
  }

  Widget _buildSlider({
    required String title,
    required double min,
    required double max,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      children: [
        Text(title),
        Slider(value: value, min: min, max: max, onChanged: onChanged),
      ],
    );
  }

  Widget _getLayout(int selectedLayout, List<Image?> images) {
    Widget slot(int index) {
      return Container(

        margin: EdgeInsets.all(vm.spacing),
        decoration: BoxDecoration(
          color: Colors.grey,
          border: Border.all(color: Colors.black, width: vm.borderWidth),
          borderRadius: BorderRadius.circular(vm.borderRadius),
        ),
        clipBehavior: Clip.hardEdge,
        child: images.length > index && images[index] != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(vm.borderRadius),
          child: Image(
            image: images[index]!.image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        )
            : const Center(
          child: Icon(Icons.add, color: Colors.white, size: 40),
        ),
      );
    }

    switch (selectedLayout) {
      case 1:
        return Row(
          children: [
            Expanded(child: slot(0)),
            Expanded(child: slot(1)),
          ],
        );
      case 2:
        return Row(
          children: [
            Expanded(child: slot(0)),
            Expanded(
              child: Column(
                children: [
                  Expanded(child: slot(1)),
                  Expanded(child: slot(2)),
                ],
              ),
            ),
          ],
        );
      case 3:
        return Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(child: slot(0)),
                  Expanded(child: slot(1)),
                ],
              ),
            ),
            Expanded(child: slot(2)),
          ],
        );
      case 4:
        return Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(child: slot(0)),
                  Expanded(child: slot(1)),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(child: slot(2)),
                  Expanded(child: slot(3)),
                ],
              ),
            ),
          ],
        );
      default:
        return const SizedBox();
    }
  }


}
