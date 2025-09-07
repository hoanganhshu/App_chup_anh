import 'package:app_chup_anh/view/Account_Screen.dart';
import 'package:app_chup_anh/view/Discover_Screen.dart';
import 'package:app_chup_anh/view/FeedBack_Screen.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:app_chup_anh/viewModels/home_viewModels.dart';
import 'Discover_Screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  _HomeScreenState createState() => _HomeScreenState();

}


class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    // Gọi fetchNatureWallpapers sau một khoảng thời gian ngắn, đảm bảo widget đã được xây dựng
    Future.delayed(Duration.zero, () {
      if (mounted) {
        Provider.of<HomeViewModels>(context as BuildContext, listen: false).fetchNatureWallpapers();
      }
    });
  }



  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<HomeViewModels>(context);
    vm.fetchNatureWallpapers();



    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFunctionGrid(vm, context),
            const SizedBox(height: 25),
            _buildWallpaperSection(),
            const SizedBox(height: 24),
            _buildBottomAction(context),
          ],
        ),
      ),
    );
  }


  Widget _buildFunctionGrid(HomeViewModels vm, BuildContext context) {
    return StaggeredGrid.count(
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        _buildMenuItem(
            "Edit Photo", "assets/edit.png", vm, context, isLarge: true),
        _buildMenuItem("Quick Edit", "assets/camera.png", vm, context),
        _buildMenuItem("Compress", "assets/compress.png", vm, context),
        _buildMenuItem("RemoveBG", "assets/nature.png", vm, context),
        _buildMenuItem(
            "Photo Collage", "assets/photo_college.png", vm, context),
      ],
    );
  }

  Widget _buildMenuItem(String title,
      String assetsPath,
      HomeViewModels vm,
      BuildContext context, {
        bool isLarge = false,
      }) {
    final double tileHeight = isLarge ? 312 : 150;

    return StaggeredGridTile.extent(
      crossAxisCellCount: 1,
      mainAxisExtent: tileHeight,
      child: GestureDetector(
        onTap: () => vm.menuOnTap(title, context),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white.withOpacity(0.15),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(assetsPath, height: 48),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWallpaperSection() {
    return Consumer<HomeViewModels>(builder: (context, vm, _) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Khám phá Wallpaper",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: vm.wallpapers.length, // Sử dụng số lượng ảnh trong wallpapers
              itemBuilder: (context, index) {
                String url = vm.wallpapers[index];  // Lấy URL ảnh từ wallpapers
                print('Loading image from URL: $url');  // In ra URL để kiểm tra
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      url,
                      width: 160, // Điều chỉnh kích thước ảnh
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        print("Error loading image: $error"); // In lỗi vào console để kiểm tra
                        return Icon(Icons.error, color: Colors.red); // Hiển thị icon lỗi nếu không tải được ảnh
                      },
                    ),
                  ),
                );
              },
            ),
          )
          ,
        ],
      );
    });
  }



  Widget _buildBottomAction(BuildContext context) {

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1220),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blueGrey.shade700, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildBottomItem(Icons.public, "Discover", () {  Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DiscoverScreen()),
          );}),
          _buildBottomItem(Icons.feedback, "Feed back", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FeedbackScreen()),
            );
          }),
          _buildBottomItem(Icons.manage_accounts, "Account", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AccountScreen()),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBottomItem(IconData icon, String label, VoidCallback onTap) {
    HomeViewModels vm;
    return GestureDetector(
      onTap: onTap ,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 6),
          Text(
              label, style: const TextStyle(color: Colors.white, fontSize: 14)),
        ],
      ),
    );
  }



}


