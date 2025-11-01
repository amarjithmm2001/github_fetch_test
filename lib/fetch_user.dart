import 'dart:convert';

import 'package:github_fetch_test/user.dart';
import 'package:http/http.dart' as http;

class FetchUser {
  static Future<User?> fetchUser(String username) async {
    String baseUrl = "https://api.github.com/users/$username";
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return User.fromJson(data);
      } else {
        return null;
      }
    } catch (e) {
      print("Error fetching user: $e");
      return null;
    }
  }
}
