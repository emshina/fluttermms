import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class MealsListScreen extends StatefulWidget {
  @override
  _MealsListScreenState createState() => _MealsListScreenState();
}

class _MealsListScreenState extends State<MealsListScreen> {

  List meals = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchMeals();
  }

  void fetchMeals() async {
    final res = await AuthService.getMeals();

    setState(() {
      meals = res;
      loading = false;
    });
  }

  void deleteMeal(int id) async {
    await AuthService.deleteMeal(id);
    fetchMeals();
  }

  void toggleMeal(Map meal) async {
    await AuthService.updateMeal(
      id: meal["id"],
      name: meal["name"],
      startHour: meal["start_hour"],
      endHour: meal["end_hour"],
      price: double.parse(meal["price"].toString()),
      isActive: !meal["is_active"],
    );

    fetchMeals();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Meals")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: meals.length,
              itemBuilder: (context, index) {

                final m = meals[index];

                return ListTile(
                  title: Text(m["name"]),
                  subtitle: Text(
                    "${m["start_hour"]} - ${m["end_hour"]} | ${m["price"]}"
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      Switch(
                        value: m["is_active"],
                        onChanged: (_) => toggleMeal(m),
                      ),

                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            "/edit-meal",
                            arguments: m,
                          );
                        },
                      ),

                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteMeal(m["id"]),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}