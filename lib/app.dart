import 'package:flutter/material.dart';
import 'core/routes.dart';
import 'core/theme.dart';

class CharityMiniApp extends StatelessWidget {
  const CharityMiniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Charity Mini App',
      debugShowCheckedModeBanner: false,
   
      theme: AppTheme.lightTheme,
      
      initialRoute: Routes.splash,
   
      onGenerateRoute: Routes.generateRoute,
    );
  }
}