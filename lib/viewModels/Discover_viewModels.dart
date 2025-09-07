import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DiscoverViewModel extends ChangeNotifier {
  final String _apiKey = "fsBdvCxGPkzT9soHiREB3Ba5xwlWZGFdzVss5tCgDdPoQLHQ1wLsyslk"; // 🔹 Thay bằng API key thật
  List<String> _images = [];
  bool _isLoading = false;

  List<String> get images => _images;
  bool get isLoading => _isLoading;

  Future<void> fetchWallpapers() async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse("https://api.pexels.com/v1/search?query=nature&per_page=30");
    final response = await http.get(url, headers: {
      "Authorization": _apiKey,
    });

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      _images = (data["photos"] as List)
          .map((p) => p["src"]["medium"] as String)
          .toList();
    }

    _isLoading = false;
    notifyListeners();
  }
}
