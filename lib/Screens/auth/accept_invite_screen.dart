import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class AcceptInviteScreen extends StatefulWidget {
  @override
  _AcceptInviteScreenState createState() => _AcceptInviteScreenState();
}

class _AcceptInviteScreenState extends State<AcceptInviteScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String message = "";
  bool loading = false;

  void submit() async {
    setState(() => loading = true);

    final res = await AuthService.acceptManagerInvite(
      email: emailController.text,
      password: passwordController.text,
    );

    setState(() {
      loading = false;
      message = res["message"] ?? res["error"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Set Password")),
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
              onPressed: loading ? null : submit,
              child: Text(loading ? "Processing..." : "Set Password"),
            ),

            SizedBox(height: 20),
            Text(message),
          ],
        ),
      ),
    );
  }
}