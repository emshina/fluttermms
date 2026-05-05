import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class EditKitchenScreen extends StatefulWidget {
  const EditKitchenScreen({super.key});

  @override
  _EditKitchenScreenState createState() => _EditKitchenScreenState();
}

class _EditKitchenScreenState extends State<EditKitchenScreen> {
  final nameController = TextEditingController();
  final locationController = TextEditingController();
  
  List managers = [];
  int? selectedManagerId;
  bool isInitialized = false;
  late Map kitchen;
  bool loadingManagers = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isInitialized) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is Map) {
        kitchen = args;
        nameController.text = kitchen["kitchen_name"];
        locationController.text = kitchen["location"];
        selectedManagerId = kitchen["manager_id"];
        fetchManagers();
      }
      isInitialized = true;
    }
  }

  void fetchManagers() async {
    final data = await AuthService.getManagersDropdown();
    setState(() {
      managers = data;
      loadingManagers = false;
    });
  }

  void update() async {
    await AuthService.updateKitchen(
      id: kitchen["id"],
      name: nameController.text,
      location: locationController.text,
      managerId: selectedManagerId,
    );
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Kitchen")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Kitchen Name")),
            TextField(controller: locationController, decoration: const InputDecoration(labelText: "Location")),
            const SizedBox(height: 20),
            
            loadingManagers 
              ? const CircularProgressIndicator()
              : DropdownButtonFormField<int>(
                  value: selectedManagerId,
                  hint: const Text("Assign Manager"),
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
            ElevatedButton(
              onPressed: update,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              child: const Text("Update Kitchen"),
            ),
          ],
        ),
      ),
    );
  }
}