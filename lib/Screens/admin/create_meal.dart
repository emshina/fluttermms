import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class CreateMealScreen extends StatefulWidget {
  @override
  _CreateMealScreenState createState() => _CreateMealScreenState();
}

class _CreateMealScreenState extends State<CreateMealScreen> {

  final nameController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();
  final priceController = TextEditingController();

  String message = "";
  bool loading = false;

  void createMeal() async {
    setState(() => loading = true);

    final res = await AuthService.createMeal(
      name: nameController.text,
      startHour: int.parse(startController.text),
      endHour: int.parse(endController.text),
      price: double.parse(priceController.text),
    );

    setState(() {
      loading = false;
      message = res["message"] ?? res["error"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Meal")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Meal Name (e.g Lunch)"),
            ),

            TextField(
              controller: startController,
              decoration: InputDecoration(labelText: "Start Hour (0-23)"),
              keyboardType: TextInputType.number,
            ),

            TextField(
              controller: endController,
              decoration: InputDecoration(labelText: "End Hour (0-23)"),
              keyboardType: TextInputType.number,
            ),

            TextField(
              controller: priceController,
              decoration: InputDecoration(labelText: "Price"),
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : createMeal,
              child: Text(loading ? "Creating..." : "Create Meal"),
            ),

            SizedBox(height: 20),
            Text(message),
          ],
        ),
      ),
    );
  }
}