import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsAppHelper {
  // Static banaya hai taaki direct call ho sake
  static Future<void> openWhatsApp({
    String phone = "919876543210",
    String message = "Hello Agrawal Jewellers!"
  }) async {

    // [UI_LOGIC_MARKER]: Data cleaning for WhatsApp API compatibility
    String cleanNumber = phone.replaceAll('+', '').replaceAll(' ', '');

    // [UI_LOGIC_MARKER]: Encoding message for URL safety
    String encodedMsg = Uri.encodeComponent(message);

    // [UI_LOGIC_MARKER]: Platform specific URL selection
    Uri whatsappUri;
    if (Platform.isIOS) {
      whatsappUri = Uri.parse("https://wa.me/$cleanNumber?text=$encodedMsg");
    } else {
      whatsappUri = Uri.parse("whatsapp://send?phone=$cleanNumber&text=$encodedMsg");
    }

    try {
      // [BACKEND_REQUIRED_HERE #1]
      // [Logic: Verify if the phone number is white-listed or valid from the backend if needed]
      debugPrint("BACKEND_POINT_#1: Attempting to launch WhatsApp for $cleanNumber");

      // 4. Check karo ki URL open ho sakta hai ya nahi
      if (await canLaunchUrl(whatsappUri)) {
        debugPrint("UI_LOGIC: WhatsApp App found, launching...");
        await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      } else {
        // [BACKEND_REQUIRED_HERE #2]
        // [Logic: Log failure to analytics—could indicate WhatsApp is not installed]
        debugPrint("BACKEND_POINT_#2: WhatsApp App not found. Redirecting to Browser.");

        Uri webUri = Uri.parse("https://wa.me/$cleanNumber?text=$encodedMsg");
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // [BACKEND_REQUIRED_HERE #3]
      // [Logic: Error reporting to crashlytics or central log]
      debugPrint('BACKEND_POINT_#3: WhatsApp Execution Error: $e');
    }
  }
}