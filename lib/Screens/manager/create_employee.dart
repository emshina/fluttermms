import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../services/auth_service.dart';

class CreateEmployeeScreen extends StatefulWidget {
  const CreateEmployeeScreen({super.key});

  @override
  _CreateEmployeeScreenState createState() => _CreateEmployeeScreenState();
}

class _CreateEmployeeScreenState extends State<CreateEmployeeScreen> {
  final nameController = TextEditingController();
  final codeController = TextEditingController();
  final expiryController = TextEditingController();

  List departments = [];
  int? selectedDeptId;
  String? generatedEmpCode;
  bool loading = false;
  bool loadingDepts = true;

  @override
  void initState() {
    super.initState();
    fetchDepts();
  }

  void fetchDepts() async {
    final data = await AuthService.getDepartmentsDropdown();
    setState(() {
      departments = data;
      loadingDepts = false;
    });
  }

  // Professional Date Picker
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        expiryController.text = picked.toString().split(' ')[0]; // YYYY-MM-DD
      });
    }
  }

  void handleCreate() async {
    if (selectedDeptId == null) return;
    setState(() => loading = true);

    final res = await AuthService.createEmployee(
      name: nameController.text,
      empCode: codeController.text,
      departmentId: selectedDeptId!,
      expiryDate: expiryController.text,
    );

    setState(() {
      loading = false;
      if (res.containsKey("emp_code")) {
        generatedEmpCode = res["emp_code"];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Employee")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Full Name")),
            TextField(controller: codeController, decoration: const InputDecoration(labelText: "Employee ID / Code")),
            
            const SizedBox(height: 15),
            
            loadingDepts 
              ? const CircularProgressIndicator()
              : DropdownButtonFormField<int>(
                  hint: const Text("Select Department"),
                  items: departments.map((d) => DropdownMenuItem<int>(
                    value: d["id"], child: Text(d["dept_name"]),
                  )).toList(),
                  onChanged: (val) => setState(() => selectedDeptId = val),
                ),

            TextField(
              controller: expiryController,
              decoration: const InputDecoration(labelText: "Expiry Date", suffixIcon: Icon(Icons.calendar_today)),
              readOnly: true,
              onTap: () => _selectDate(context),
            ),

            const SizedBox(height: 30),

            loading 
              ? const CircularProgressIndicator()
              : ElevatedButton(onPressed: handleCreate, child: const Text("Generate Employee & QR")),

            if (generatedEmpCode != null) ...[
              const Divider(height: 50),
              const Text("Employee QR Code Ready", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              QrImageView(data: generatedEmpCode!, size: 200),
              const SizedBox(height: 10),
              Text("Code: $generatedEmpCode"),
              ElevatedButton.icon(
                onPressed: () { /* We can add Share/Save logic here */ },
                icon: const Icon(Icons.download),
                label: const Text("Download QR"),
              )
            ]
          ],
        ),
      ),
    );
  }
}