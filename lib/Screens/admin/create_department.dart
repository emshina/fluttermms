import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class CreateDepartmentScreen extends StatefulWidget {
  const CreateDepartmentScreen({super.key});

  @override
  _CreateDepartmentScreenState createState() => _CreateDepartmentScreenState();
}

class _CreateDepartmentScreenState extends State<CreateDepartmentScreen> {
  final controller = TextEditingController();
  String message = "";
  bool loading = false;
  Color messageColor = Colors.red;

  void createDept() async {
    if (controller.text.trim().isEmpty) {
      setState(() {
        message = "Please enter a department name";
        messageColor = Colors.red;
      });
      return;
    }

    setState(() => loading = true);

    final res = await AuthService.createDepartment(
      deptName: controller.text.trim(),
    );

    setState(() {
      loading = false;
      if (res.containsKey("message")) {
        message = res["message"];
        messageColor = Colors.green;
        controller.clear(); // Clear input on success
      } else {
        message = res["error"] ?? "Failed to create department";
        messageColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Department")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.business, size: 64, color: Colors.blue),
            const SizedBox(height: 20),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Department Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.add_business),
              ),
            ),
            const SizedBox(height: 20),
            loading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: createDept,
                      child: const Text("Create Department"),
                    ),
                  ),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: messageColor, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}