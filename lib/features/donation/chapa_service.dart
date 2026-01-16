import 'dart:convert';
import 'package:http/http.dart' as http;

class ChapaService {
  static const String _baseUrl = "https://api.chapa.co/v1/transaction/initialize";
  
  
  static const String _secretKey = "YOUR_CHAPA_SECRET_KEY";

  
  static Future<String?> initializePayment({
    required String email,
    required double amount,
    required String txRef,
    String campaignTitle = "Charity Donation",
  }) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          "Authorization": "Bearer $_secretKey",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "amount": amount.toString(),
          "currency": "ETB",
          "email": email,
          "tx_ref": txRef,
          "callback_url": "https://webhook.site/your-unique-id", 
          "return_url": "https://example.com/success", 
          "customization": {
            "title": campaignTitle,
            "description": "Donation for $campaignTitle",
          }
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["status"] == "success") {
        return data["data"]["checkout_url"];
      } else {
        print("Chapa Error: ${data['message']}");
        return null;
      }
    } catch (e) {
      print("Connection Error: $e");
      return null;
    }
  }
}