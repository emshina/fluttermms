import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class DepartmentListScreen extends StatefulWidget {
  @override
  _DepartmentListScreenState createState() => _DepartmentListScreenState();
}

class _DepartmentListScreenState extends State<DepartmentListScreen> {

  List departments = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchDepartments();
  }

  void fetchDepartments() async {
    final res = await AuthService.getDepartments();

    setState(() {
      departments = res;
      loading = false;
    });
  }

  void deleteDept(int id) async {
    await AuthService.deleteDepartment(id);
    fetchDepartments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Departments")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: departments.length,
              itemBuilder: (context, index) {

                final d = departments[index];

                return ListTile(
                  title: Text(d["dept_name"]),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          // Wait for the result of the edit screen
                          final refresh = await Navigator.pushNamed(
                            context,
                            "/edit-department",
                            arguments: d, // 'd' is the department Map from your ListView
                          );

                          // If the edit screen returned 'true', refresh the list
                          if (refresh == true) {
                            fetchDepartments();
                          }
                        },
                      ),

                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteDept(d["id"]),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}