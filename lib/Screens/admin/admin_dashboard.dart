import 'package:flutter/material.dart';

class AdminDashboard extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Dashboard")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/create-manager");
              },
              child: Text("Create Manager"),
            ),

            SizedBox(height: 10),

            // Change "Manage Departments" to go to the List Screen
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/departments-list"); // <--- Point this to the LIST
              },
              child: const Text("Manage Departments"),
            ),

            ElevatedButton(
              onPressed: () {},
              child: Text("Manage Kitchens"),
            ),

            ElevatedButton(
              onPressed: () {},
              child: Text("Manage Employees"),
            ),
            ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, "/view-managers");
            },
            icon: const Icon(Icons.people),
            label: const Text("View All Managers"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, "/create-department");
            },
            child: Text("Create Department"),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, "/create-kitchen");
            },
            child: Text("Create Kitchen"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, "/kitchens");
            },
            child: Text("View Kitchens"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, "/create-employee");
            },
            child: Text("Create Employee"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, "/employees-list");
            },
            child: Text("Employee List"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, "/create-meal");
            },
            child: Text("Create Meal"),
          ), 
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, "/meals");
            },
            child: Text("Manage Meals"),
          ),    
          ],
        ),
      ),
    );
  }
}