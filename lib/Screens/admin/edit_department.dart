import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class EditDepartmentScreen extends StatefulWidget {
  const EditDepartmentScreen({super.key});

  @override
  State<EditDepartmentScreen> createState() => _EditDepartmentScreenState();
}

class _EditDepartmentScreenState extends State<EditDepartmentScreen> {
  late TextEditingController controller;
  Map? dept; // We use ? because it starts as null
  bool isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // This is the correct way to get data from Navigator.pushNamed
    if (!isInitialized) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is Map) {
        dept = args;
        controller = TextEditingController(text: dept!["dept_name"]);
      } else {
        controller = TextEditingController();
      }
      isInitialized = true;
    }
  }

  void update() async {
    if (dept == null || controller.text.isEmpty) return;

    // This calls the method we added to your AuthService
    await AuthService.updateDepartment(
      dept!["id"],
      controller.text,
    );

    if (mounted) {
      Navigator.pop(context, true); // Returns to the list screen
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Department")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Department Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: update,
                child: const Text("Update"),
              ),
            )
          ],
        ),
      ),
    );
  }
}