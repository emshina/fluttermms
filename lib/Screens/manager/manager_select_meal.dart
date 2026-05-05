import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class SelectMealScreen extends StatefulWidget {
  @override
  _SelectMealScreenState createState() => _SelectMealScreenState();
}

class _SelectMealScreenState extends State<SelectMealScreen> {

  List meals = [];
  int? selectedMealId;

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  void loadMeals() async {
    final res = await AuthService.getMeals();

    setState(() {
      meals = res.where((m) => m["is_active"] == true).toList();
    });
  }

  void goToScanner() {
    if (selectedMealId == null) return;

    Navigator.pushNamed(
      context,
      "/scanner",
      arguments: selectedMealId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Meal")),
      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              itemCount: meals.length,
              itemBuilder: (context, index) {

                final m = meals[index];

                return RadioListTile(
                  title: Text(m["name"]),
                  subtitle: Text("${m["start_hour"]} - ${m["end_hour"]}"),
                  value: m["id"],
                  groupValue: selectedMealId,
                  onChanged: (val) {
                    setState(() {
                      selectedMealId = val as int;
                    });
                  },
                );
              },
            ),
          ),

          ElevatedButton(
            onPressed: goToScanner,
            child: Text("Continue to Scan"),
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}