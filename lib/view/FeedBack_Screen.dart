import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_chup_anh/viewModels/FeedBack_viewModels.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<FeedbackViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[900],
        title: const Text("Feed Back", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: const Color(0xFF0F172A),
      body: Center( // Bọc Column trong Center để căn giữa
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,  // Căn giữa theo chiều dọc
            crossAxisAlignment: CrossAxisAlignment.center,  // Căn giữa theo chiều ngang
            children: [
              // TextField để nhập góp ý
              TextField(
                onChanged: vm.updateFeedback,
                maxLines: 5,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Nhập góp ý của bạn...",
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.1),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Nút gửi góp ý
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: vm.isSending
                      ? null
                      : () => vm.sendFeedback(context),
                  icon: vm.isSending
                      ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : const Icon(Icons.send),
                  label: Text(vm.isSending ? "Đang gửi..." : "Gửi góp ý"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

