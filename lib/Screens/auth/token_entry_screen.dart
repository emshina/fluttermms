import 'package:flutter/material.dart';

class TokenEntryScreen extends StatefulWidget {
  const TokenEntryScreen({super.key});

  @override
  State<TokenEntryScreen> createState() => _TokenEntryScreenState();
}

class _TokenEntryScreenState extends State<TokenEntryScreen> {
  final tokenController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Enter Invite Token")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("Please paste the UUID token you received:"),
            const SizedBox(height: 10),
            TextField(
              controller: tokenController,
              decoration: const InputDecoration(
                labelText: "Invite Token",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (tokenController.text.isNotEmpty) {
                  // 🔥 ADD THE NAVIGATION HERE
                  Navigator.pushNamed(
                    context,
                    '/invite-setup',
                    arguments: tokenController.text, // Sending the string to main.dart
                  );
                }
              },
              child: const Text("Continue Setup"),
            ),
          ],
        ),
      ),
    );
  }
}