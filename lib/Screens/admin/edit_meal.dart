import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class EditMealScreen extends StatefulWidget {
  const EditMealScreen({super.key});

  @override
  _EditMealScreenState createState() => _EditMealScreenState();
}

class _EditMealScreenState extends State<EditMealScreen> {
  final nameController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();
  final priceController = TextEditingController();
  
  late Map meal;
  bool isInitialized = false;
  bool isActive = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isInitialized) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is Map) {
        meal = args;
        nameController.text = meal["name"];
        startController.text = meal["start_hour"].toString();
        endController.text = meal["end_hour"].toString();
        priceController.text = meal["price"].toString();
        isActive = meal["is_active"];
      }
      isInitialized = true;
    }
  }

  void update() async {
    await AuthService.updateMeal(
      id: meal["id"],
      name: nameController.text,
      startHour: int.parse(startController.text),
      endHour: int.parse(endController.text),
      price: double.parse(priceController.text),
      isActive: isActive,
    );
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Meal")),
      // app_bar: AppBar(title: const Text("Edit Meal")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Meal Name")),
            TextField(controller: startController, decoration: const InputDecoration(labelText: "Start Hour"), keyboardType: TextInputType.number),
            TextField(controller: endController, decoration: const InputDecoration(labelText: "End Hour"), keyboardType: TextInputType.number),
            TextField(controller: priceController, decoration: const InputDecoration(labelText: "Price"), keyboardType: TextInputType.number),
            
            SwitchListTile(
              title: const Text("Is Active"),
              value: isActive,
              onChanged: (val) => setState(() => isActive = val),
            ),

            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: update,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              child: const Text("Save Changes"),
            ),
          ],
        ),
      ),
    );
  }
}