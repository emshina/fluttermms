import 'package:flutter/material.dart';
// import '../services/auth_service.dart';
import '../../services/auth_service.dart';
import '../../services/api.dart';

// import 'api.dart'; // Or the correct path to your api.dart file

class CompanySignupScreen extends StatefulWidget {
  @override
  _CompanySignupScreenState createState() => _CompanySignupScreenState();
}

class _CompanySignupScreenState extends State<CompanySignupScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  bool loading = false;
  String message = "";

  // void signup() async {
  //   setState(() => loading = true);

  //   final res = await AuthService.companySignup(
  //     name: nameController.text,
  //     email: emailController.text,
  //   );

  //   setState(() {
  //     loading = false;
  //     message = res["message"] ?? "Error occurred";
  //   });
  // }

  void signup() async {
  setState(() => loading = true);
  
  print("Attempting to connect to: $baseUrl/companies/signup/"); // ADD THIS

  final res = await AuthService.companySignup(
    name: nameController.text,
    email: emailController.text,
  );

  print("Response received: $res"); // ADD THIS

  setState(() {
    loading = false;
    message = res["message"] ?? "Error occurred";
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Company Signup")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: "Company Name")),
            TextField(controller: emailController, decoration: InputDecoration(labelText: "Email")),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : signup,
              child: Text(loading ? "Loading..." : "Sign Up"),
            ),

            SizedBox(height: 20),
            Text(message),
          ],
        ),
      ),
    );
  }
}