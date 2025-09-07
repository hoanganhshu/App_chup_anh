import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_chup_anh/viewModels/auth_viewModels.dart';

class AuthScreen extends StatefulWidget{
  const AuthScreen({super.key});
@override
  _AuthScreenState createState()=> _AuthScreenState();


}
class _AuthScreenState extends State<AuthScreen>{

  final inputControler=TextEditingController();
  final passwordControler=TextEditingController();


  // Kiểm tra email
  bool isEmail(String input) {
    final emailRegex = RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
    return emailRegex.hasMatch(input);
  }

  // Kiểm tra số điện thoại
  bool isPhoneNumber(String input) {
    final phoneRegex = RegExp(r"^(?:\+?84)?\d{9,10}$");
    return phoneRegex.hasMatch(input);
  }

  // Hàm xử lý đăng nhập
  void _handleLogin() {
    final input = inputControler.text.trim();
    final password = passwordControler.text.trim();

    final authViewModel = Provider.of<AuthViewModels>(context, listen: false);

    // Kiểm tra và gọi phương thức đăng nhập tương ứng
    if (isEmail(input)) {
      // Nếu là email, gọi hàm đăng nhập qua email
      authViewModel.signInWithEmail(input, password, context);

    } else {
      // Nếu không hợp lệ, hiển thị thông báo lỗi
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Vui lòng nhập email hoặc số điện thoại hợp lệ')));
    }

  }

  @override
  Widget build(BuildContext context) {
    final vm=Provider.of<AuthViewModels>(context);
    // TODO: implement build
    return Scaffold(backgroundColor: Colors.pink[100],
      body: Center(child: Padding(padding: const EdgeInsets.all(24),child:
        Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 50,),
          Text(vm.islogin?'Đăng nhập ': 'Đăng kí',style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 30,color: Colors.pinkAccent),),
          const SizedBox(height: 30,),
          if (!vm.islogin)
            Container(
              width: 330,
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE4E1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                controller: vm.nameController, // Thêm controller trong ViewModel
                decoration: const InputDecoration(
                  hintText: 'Nhập tên của bạn',
                  border: InputBorder.none,
                ),
              ),
            ),

          if (!vm.islogin)
        Container(
        width: 330,
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFE4E1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: TextField(
          controller: vm.nameController, // Thêm controller trong ViewModel
          decoration: const InputDecoration(
            hintText: 'Nhập tên của bạn',
            border: InputBorder.none,
          ),
        ),
      ),

          Container(width:330,height:50,padding: EdgeInsets.symmetric(horizontal: 12),decoration: BoxDecoration( color: Color(0xFFFFE4E1),borderRadius: BorderRadius.circular(10)),child:
          TextField(controller: inputControler,decoration: InputDecoration(hintText: 'Nhập email của bạn',border: InputBorder.none),
          )),
          const SizedBox(height: 15,),
          Container(width:330,height:50,padding: EdgeInsets.symmetric(horizontal: 12),decoration: BoxDecoration(color: Color(0xFFFFE4E1),borderRadius: BorderRadius.circular(10)),child:
          TextField(controller: passwordControler,decoration: InputDecoration(hintText: 'Nhập mật khẩu của bạn ',border: InputBorder.none),
          )),const SizedBox(height: 40,),
          Container(width: 230,height: 50,child:
          ElevatedButton(onPressed: _handleLogin, child: Text(vm.islogin?'Đăng nhập':'Đăng kí ',style: const TextStyle(fontSize: 23,color: Colors.pinkAccent,fontWeight: FontWeight.bold),) ),),
          const SizedBox(height: 20,),
          Text('Hoặc' , style: TextStyle(fontSize: 20,color: Colors.black),),
          const SizedBox(height: 20,),
          ElevatedButton.icon(
            onPressed: () => vm.signInWithGoogle(context), // Gọi hàm đăng nhập bằng Google
            icon: Image.asset('assets/icon_google.png',width: 25,), // Icon Google
            label: const Text("Đăng nhập bằng Google",style: TextStyle(fontSize: 15),),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 20,),
          Row(mainAxisAlignment: MainAxisAlignment.center,children: [Text(vm.islogin?'Bạn chưa có tài khoản ?':'Bạn đã có tài khoản'),TextButton(onPressed : vm.toggleForm,
           child: Text(vm.islogin?'Đăng kí':'Đăng nhập',style: TextStyle(fontSize: 15,color: Colors.pink),))],),


        ],),),),
    );
  }
}