import 'package:flutter/material.dart';

class AppConstants {

  static const String appName = "CharityMiniApp";
  static const String currency = "ETB";

 
  static const Color primaryColor = Color(0xFF00B23D);
  static const Color primaryGreen = Color(
    0xFF00B23D,
  ); 
  static const Color navyColor = Color(0xFF0A1D37);
  static const Color lightGreen = Color(0xFFE8F9EE);
  static const Color errorColor = Color(0xFFE53935);
  static const Color greyColor = Color(0xFF9E9E9E);

 
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double cardElevation = 2.0;

 
  static const String imagePath = "lib/assets/images";
  static const String logoPath = "$imagePath/logo.png";
  static const String bannerPath = "$imagePath/banner.jpg";

  
  static const Map<String, String> categoryImages = {
    "Education":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAO0YJO44Cw4AaBD20pu8pJXEufJ75m7yfGg&s",
    "Food":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScEa_NSU1KszfWMvmQlS--W_4s7GmHArKyzg&s",
    "Medical":
        "https://img.freepik.com/free-photo/people-preparing-box-with-food-donation_23-2148613300.jpg?semt=ais_hybrid&w=740&q=80",
    "Health":
        "https://img.freepik.com/free-photo/people-preparing-box-with-food-donation_23-2148613300.jpg?semt=ais_hybrid&w=740&q=80",
    "Infrastructure":
        "https://live-production.wcms.abc-cdn.net.au/3502f91f9296224642a2d67e5c04996a?impolicy=wcms_crop_resize&cropH=2813&cropW=5000&xPos=0&yPos=261&width=862&height=485",
  };


  static const TextStyle headingStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: navyColor,
  );

  static const TextStyle bodyStyle = TextStyle(
    fontSize: 14,
    color: Colors.black87,
  );
}
