import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  /// Offline-first login: stores credentials locally.
  /// Falls back to local auth when backend is unreachable.
  static Future<Map<String, dynamic>> login(String phone, String password) async {
    if (phone.isEmpty || password.isEmpty) {
      return {"success": false, "error": "Phone and password are required"};
    }

    final prefs = await SharedPreferences.getInstance();

    // Check if this user signed up locally before
    final storedData = prefs.getString('user_$phone');
    if (storedData != null) {
      final stored = jsonDecode(storedData);
      if (stored['password'] == password) {
        await prefs.setString('jwt_token', 'local_token_${DateTime.now().millisecondsSinceEpoch}');
        await prefs.setString('user_data', jsonEncode({"phone": phone, "xp": stored['xp'] ?? 0, "level": stored['level'] ?? 1}));
        return {"success": true, "user": {"phone": phone}};
      } else {
        return {"success": false, "error": "Incorrect password"};
      }
    }

    return {"success": false, "error": "Account not found. Please sign up first."};
  }

  /// Offline-first signup: stores credentials locally.
  static Future<Map<String, dynamic>> signup(String phone, String password) async {
    if (phone.isEmpty || password.isEmpty) {
      return {"success": false, "error": "Phone and password are required"};
    }
    if (password.length < 4) {
      return {"success": false, "error": "Password must be at least 4 characters"};
    }

    final prefs = await SharedPreferences.getInstance();

    // Check if account already exists
    final existing = prefs.getString('user_$phone');
    if (existing != null) {
      return {"success": false, "error": "Account already exists. Please login."};
    }

    // Create local account
    final userData = {"phone": phone, "password": password, "xp": 0, "level": 1};
    await prefs.setString('user_$phone', jsonEncode(userData));
    await prefs.setString('jwt_token', 'local_token_${DateTime.now().millisecondsSinceEpoch}');
    await prefs.setString('user_data', jsonEncode({"phone": phone, "xp": 0, "level": 1}));

    return {"success": true, "user": {"phone": phone}};
  }

  /// Get leaderboard: returns local demo data
  static Future<Map<String, dynamic>> getLeaderboard() async {
    // Return demo leaderboard data for offline mode
    return {
      "success": true,
      "data": [
        {"phone": "Gen Z Saver", "totalXP": 2450, "level": 5},
        {"phone": "Smart Investor", "totalXP": 1800, "level": 4},
        {"phone": "Future Planner", "totalXP": 1200, "level": 3},
        {"phone": "Savings Pro", "totalXP": 950, "level": 2},
        {"phone": "Budget Beginner", "totalXP": 400, "level": 1},
      ]
    };
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
    await prefs.remove('user_data');
  }
}
