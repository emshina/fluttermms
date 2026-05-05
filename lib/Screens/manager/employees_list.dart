import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../services/auth_service.dart';

class EmployeesListScreen extends StatefulWidget {
  @override
  _EmployeesListScreenState createState() => _EmployeesListScreenState();
}

class _EmployeesListScreenState extends State<EmployeesListScreen> {

  List employees = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchEmployees();
  }

  void fetchEmployees() async {
    final res = await AuthService.getEmployees();

    setState(() {
      employees = res;
      loading = false;
    });
  }

  void deleteEmp(int id) async {
    await AuthService.deleteEmployee(id);
    fetchEmployees();
  }

  void showQR(String code) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Employee QR Code"),
        content: SizedBox( // <--- Add this SizedBox
          width: 250,
          height: 250,
          child: Center(
            child: QrImageView(
              data: code,
              version: QrVersions.auto,
              size: 200.0,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Employees")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: employees.length,
              itemBuilder: (context, index) {

                final e = employees[index];

                return ListTile(
                  title: Text(e["name"]),
                  subtitle: Text("${e["emp_code"]} | ${e["department_name"]}"),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: Icon(Icons.qr_code),
                        onPressed: () => showQR(e["emp_code"]),
                      ),

                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            "/edit-employee",
                            arguments: e,
                          );
                        },
                      ),

                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteEmp(e["id"]),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}