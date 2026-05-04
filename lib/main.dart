import 'package:flutter/material.dart';
import 'package:mms/services/company_signup.dart';


void main() {
  runApp(const MealSystemApp());
}

class MealSystemApp extends StatelessWidget {
  const MealSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal System SaaS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // This tells Flutter which screen to show first
      home: CompanySignupScreen(), 
    );
  }
}