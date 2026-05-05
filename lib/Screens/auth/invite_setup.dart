import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class InviteSetupScreen extends StatefulWidget {
  final String token;

  const InviteSetupScreen({required this.token});

  @override
  _InviteSetupScreenState createState() => _InviteSetupScreenState();
}

class _InviteSetupScreenState extends State<InviteSetupScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool loading = false;
  String message = "";

  void completeSetup() async {
    setState(() => loading = true);

    final res = await AuthService.acceptInvite(
      token: widget.token,
      email: emailController.text,
      password: passwordController.text,
    );

    setState(() {
      loading = false;
      message = res["message"] ?? res["error"] ?? "Something went wrong";
    });

    if (res.containsKey("message")) {
      // success → go to login
      Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacementNamed(context, "/login");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Setup Admin Account")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),

            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : completeSetup,
              child: Text(loading ? "Processing..." : "Create Account"),
            ),

            SizedBox(height: 20),
            Text(message),
          ],
        ),
      ),
    );
  }
}