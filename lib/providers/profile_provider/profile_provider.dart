import 'package:flutter/material.dart';
import '../../data/models/dummy _database.dart';

class ProfileProvider with ChangeNotifier {
  // [BACKEND_REQUIRED_HERE #1]
  // [Logic: Fetch user profile from API or Local Storage on App Start]
  final Map<String, dynamic> _profileData = Dummy_Database.profileData;

  // Getters for UI
  Map<String, dynamic> get profileData => _profileData;
  String get userName => _profileData['userName'] ?? "Guest";
  String get companyName => _profileData['companyName'] ?? "";
  String get version => _profileData['version'] ?? "";
  List get quickActions => _profileData['quickActions'] ?? [];
  List get sections => _profileData['sections'] ?? [];

  // 2. Action Handling Logic
  void handleAction(String label, BuildContext context) {
    // [UI_LOGIC_MARKER]: Dispatching actions based on menu label
    debugPrint("BACKEND_POINT_#2: Action triggered for label: $label");

    if (label == "Logout") {
      // [BACKEND_REQUIRED_HERE #2]
      // [Logic: Clear Auth Tokens, Clear Local Cache, and Call Logout API]
      debugPrint("BACKEND_POINT_#2: User Logged Out: $userName");

      // [UI_LOGIC_MARKER]: Navigate to Login Screen after clearing session
    } else {
      // [BACKEND_REQUIRED_HERE #3]
      // [Logic: Analytics tracking - Check which profile section is most visited]
      debugPrint("BACKEND_POINT_#3: Navigating to: $label");

      // [UI_LOGIC_MARKER]: Navigator.push specific screen logic
    }

    notifyListeners();
  }
}