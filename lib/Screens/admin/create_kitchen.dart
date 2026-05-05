import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class CreateKitchenScreen extends StatefulWidget {
  const CreateKitchenScreen({super.key});

  @override
  _CreateKitchenScreenState createState() => _CreateKitchenScreenState();
}

class _CreateKitchenScreenState extends State<CreateKitchenScreen> {
  final nameController = TextEditingController();
  final locationController = TextEditingController();
  
  List managers = []; // List of manager objects from API
  int? selectedManagerId;
  bool loadingManagers = true;
  bool submitting = false;
  String message = "";

  @override
  void initState() {
    super.initState();
    fetchManagers();
  }

  void fetchManagers() async {
    final data = await AuthService.getManagersDropdown();
    setState(() {
      managers = data;
      loadingManagers = false;
    });
  }

  void createKitchen() async {
    setState(() => submitting = true);

    final res = await AuthService.createKitchen(
      name: nameController.text,
      location: locationController.text,
      managerId: selectedManagerId,
    );

    setState(() {
      submitting = false;
      message = res["message"] ?? res["error"];
    });
    
    if (res.containsKey("message")) {
      nameController.clear();
      locationController.clear();
      setState(() => selectedManagerId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Kitchen")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Kitchen Name")),
            TextField(controller: locationController, decoration: const InputDecoration(labelText: "Location")),
            
            const SizedBox(height: 20),
            
            // --- MANAGER DROPDOWN ---
            loadingManagers 
              ? const CircularProgressIndicator()
              : DropdownButtonFormField<int>(
                  value: selectedManagerId,
                  hint: const Text("Select Manager (Optional)"),
                  items: managers.map((m) {
                    return DropdownMenuItem<int>(
                      value: m["id"],
                      child: Text(m["full_name"]),
                    );
                  }).toList(),
                  onChanged: (val) => setState(() => selectedManagerId = val),
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                ),

            const SizedBox(height: 30),

            submitting 
              ? const CircularProgressIndicator()
              : ElevatedButton(
                  onPressed: createKitchen,
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  child: const Text("Create Kitchen"),
                ),

            const SizedBox(height: 20),
            Text(message, style: TextStyle(color: message.contains("success") ? Colors.green : Colors.red)),
          ],
        ),
      ),
    );
  }
}