import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class CreateAdminInviteScreen extends StatefulWidget {
  final int companyId;

  const CreateAdminInviteScreen({required this.companyId});

  @override
  State<CreateAdminInviteScreen> createState() => _CreateAdminInviteScreenState();
}

class _CreateAdminInviteScreenState extends State<CreateAdminInviteScreen> {

  final emailController = TextEditingController();
  String message = "";

  void createInvite() async {

    final res = await AuthService.createAdminInvite(
      companyId: widget.companyId,
      email: emailController.text,
    );

    setState(() {
      message = res["invite_link"] ?? res["error"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Invite Company Admin")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Admin Email"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: createInvite,
              child: Text("Generate Invite"),
            ),

            SizedBox(height: 20),

            SelectableText(message), // 🔥 COPY LINK
          ],
        ),
      ),
    );
  }
}