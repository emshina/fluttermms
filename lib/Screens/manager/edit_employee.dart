import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../services/auth_service.dart';

class EditEmployeeScreen extends StatefulWidget {
  const EditEmployeeScreen({super.key});

  @override
  _EditEmployeeScreenState createState() => _EditEmployeeScreenState();
}

class _EditEmployeeScreenState extends State<EditEmployeeScreen> {
  final nameController = TextEditingController();
  final expiryController = TextEditingController();
  
  List departments = [];
  int? selectedDeptId;
  late Map employee;
  bool isInitialized = false;
  bool loadingDepts = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isInitialized) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is Map) {
        employee = args;
        nameController.text = employee["name"];
        expiryController.text = employee["expiry_date"];
        selectedDeptId = employee["department_id"];
        fetchDepts();
      }
      isInitialized = true;
    }
  }

  void fetchDepts() async {
    final data = await AuthService.getDepartmentsDropdown();
    setState(() {
      departments = data;
      loadingDepts = false;
    });
  }

  void update() async {
    await AuthService.updateEmployee(
      id: employee["id"],
      name: nameController.text,
      departmentId: selectedDeptId!,
      expiryDate: expiryController.text,
      isActive: true, // You can add a switch for this if needed
    );
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Employee")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // QR Preview at the top
            Center(
              child: Column(
                children: [
                  QrImageView(data: employee["emp_code"], size: 150),
                  Text("ID: ${employee["emp_code"]}", style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const Divider(height: 40),
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Full Name")),
            const SizedBox(height: 15),
            
            loadingDepts 
              ? const CircularProgressIndicator()
              : DropdownButtonFormField<int>(
                  value: selectedDeptId,
                  items: departments.map((d) => DropdownMenuItem<int>(
                    value: d["id"], child: Text(d["dept_name"]),
                  )).toList(),
                  onChanged: (val) => setState(() => selectedDeptId = val),
                  decoration: const InputDecoration(labelText: "Department"),
                ),

            TextField(
              controller: expiryController,
              decoration: const InputDecoration(labelText: "Expiry Date"),
              readOnly: true,
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.parse(employee["expiry_date"]),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                );
                if (date != null) setState(() => expiryController.text = date.toString().split(' ')[0]);
              },
            ),

            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: update,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              child: const Text("Update Employee"),
            ),
          ],
        ),
      ),
    );
  }
}