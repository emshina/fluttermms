import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class CreateManagerScreen extends StatefulWidget {
  @override
  _CreateManagerScreenState createState() => _CreateManagerScreenState();
}

class _CreateManagerScreenState extends State<CreateManagerScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  String message = "";

  void createManager() async {

    final res = await AuthService.createManager(
      name: nameController.text,
      email: emailController.text,
    );

    setState(() {
      message = res["message"] ?? res["error"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Manager")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),

            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: createManager,
              child: Text("Create Manager"),
            ),

            SizedBox(height: 20),
            Text(message),
          ],
        ),
      ),
    );
  }
}