import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_chup_anh/viewModels/Edit_Photo_viewModels.dart';



class EditPhotoScreen extends StatefulWidget{
  const EditPhotoScreen({super.key});


  State<EditPhotoScreen> createState()=> EditphotoScreenState();

}
class EditphotoScreenState extends State<EditPhotoScreen>{
  late EditphotoViewModels vm;


  @override
  Widget build(BuildContext context) {
    vm = Provider.of<EditphotoViewModels>(context);
    // TODO: implement build
    return Scaffold(appBar:
      PreferredSize(preferredSize: Size.fromHeight(50), child:
      Container(color:Colors.blue,child: SafeArea(child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: ()=>Navigator.pop(context), icon: Icon(Icons.arrow_back)),
          Text('Edit Photo'),
        TextButton(
          onPressed: () async {
            await vm.saveImageToGallary();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Lưu ảnh thành công")),
            );
            Navigator.pop(context);
          },
          child: const Text("Done", style: TextStyle(color: Colors.white)),
        )




        ],

      ),))

      ), backgroundColor: Colors.black,
        body: Column(
            children: [
        Expanded(
        child: Center(
        child: vm.imageBytes != null
        ? Image.memory(vm.imageBytes!)
            : const Text("No image selected", style: TextStyle(color: Colors.white)),
    ),
    ),
    Container(
    padding: const EdgeInsets.symmetric(vertical: 12),
    color: Colors.grey[900],
    child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
    IconButton(
    icon: const Icon(Icons.photo, color: Colors.white),
    onPressed:()=> vm.pickImageFromGallery(),
    tooltip: "Chọn ảnh",
    ),
    IconButton(
    icon: const Icon(Icons.blur_on, color: Colors.white),
    onPressed: ()=>vm.applyBlur(context),
    tooltip: "Blur",
    ),
    IconButton(
    icon: const Icon(Icons.brightness_6, color: Colors.white),
    onPressed:()=> vm.adjust(context),
    tooltip: "Adjust",
    ),
    IconButton(
    icon: const Icon(Icons.brush, color: Colors.white),
    onPressed:()=> vm.tint(context),
    tooltip: "Tint ",),
    IconButton(
    icon: const Icon(Icons.text_format, color: Colors.white),
    onPressed: ()=>vm.addText(context),
    tooltip: "Text ",),
    IconButton(
    icon: const Icon(Icons.filter, color: Colors.white),
    onPressed:()=> vm.filter(context),
    tooltip: "Filter",),
    IconButton(
    icon: const Icon(Icons.crop, color: Colors.white),
    onPressed: ()=>vm.fit(context),
    tooltip: "Fit ",)
    ],
    ),
    ),
            ],
        ),
    );}
  @override
  void dispose() {
    vm.dispose();
    super.dispose();
  }



}
