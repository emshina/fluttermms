// import 'package:flutter/material.dart';
// import '../../services/company_service.dart';

// class SystemAdminDashboard extends StatefulWidget {
//   const SystemAdminDashboard({super.key});

//   @override
//   State<SystemAdminDashboard> createState() => _SystemAdminDashboardState();
// }

// class _SystemAdminDashboardState extends State<SystemAdminDashboard> {
//   List companies = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadData();
//   }

// void loadData() async {
//   try {
//     print("Fetching companies..."); // Debug line
//     final res = await CompanyService.getAllCompanies();
//     print("Response received: $res"); // Debug line
    
//     setState(() {
//       companies = res;
//       isLoading = false;
//     });
//   } catch (e) {
//     print("Error loading companies: $e");
//     setState(() {
//       isLoading = false;
//     });
//     // Show a snackbar so you know it failed
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Failed to load companies: $e")),
//     );
//   }
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("System Control Panel")),
//       body: isLoading 
//         ? const Center(child: CircularProgressIndicator())
//         : ListView.builder(
//             itemCount: companies.length,
//             itemBuilder: (context, index) {
//               final co = companies[index];
//               return Card(
//                 margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 child: ListTile(
//                   title: Text(co['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
//                   subtitle: Text("Registered: ${co['created_at']}"),
//                   trailing: co['is_approved'] 
//                       ? const Icon(Icons.check_circle, color: Colors.green)
//                       : const Icon(Icons.pending, color: Colors.orange),
//                   onTap: () => _showCompanyActions(co),
//                 ),
//               );
//             },
//           ),
//     );
//   }

//   void _showCompanyActions(Map co) {
//     showModalBottomSheet(
//       context: context,
//       builder: (context) => Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(co['name'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//             const Divider(),
//             if (!co['is_approved'])
//               ListTile(
//                 leading: const Icon(Icons.verified_user, color: Colors.green),
//                 title: const Text("Approve Company"),
//                 onTap: () async {
//                   await CompanyService.approveCompany(co['id']);
//                   Navigator.pop(context);
//                   loadData();
//                 },
//               ),
//             ListTile(
//               leading: const Icon(Icons.mail_outline, color: Colors.blue),
//               title: const Text("Send Admin Invite"),
//               onTap: () {
//                 Navigator.pop(context);
//                 // Redirects to the invite screen we built previously
//                 Navigator.pushNamed(context, "/create-invite", arguments: co['id']);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../services/company_service.dart';

class SystemAdminDashboard extends StatefulWidget {
  const SystemAdminDashboard({super.key});

  @override
  State<SystemAdminDashboard> createState() => _SystemAdminDashboardState();
}

class _SystemAdminDashboardState extends State<SystemAdminDashboard> {
  List companies = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // --- Logic to Fetch Data ---
  void loadData() async {
    try {
      setState(() => isLoading = true);
      print("Fetching companies..."); 
      
      final res = await CompanyService.getAllCompanies();
      
      print("Response received: $res"); 

      if (mounted) {
        setState(() {
          companies = res;
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error loading companies: $e");
      if (mounted) {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Connection Error: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("System Control Panel"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadData,
          )
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : companies.isEmpty
              ? _buildEmptyState()
              : _buildCompanyList(),
    );
  }

  // UI when no companies are found
// UI when no companies are found
    Widget _buildEmptyState() {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Fixed here
          children: [
            const Icon(Icons.business_center_outlined, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            const Text(
              "No companies found", 
              style: TextStyle(color: Colors.grey, fontSize: 18)
            ),
            TextButton(
              onPressed: loadData, 
              child: const Text("Try Again")
            ),
          ],
        ),
      );
    }
  // UI for the actual list
  Widget _buildCompanyList() {
    return ListView.builder(
      itemCount: companies.length,
      itemBuilder: (context, index) {
        final co = companies[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          elevation: 2,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: co['is_approved'] ? Colors.green.shade100 : Colors.orange.shade100,
              child: Icon(
                co['is_approved'] ? Icons.business : Icons.hourglass_empty,
                color: co['is_approved'] ? Colors.green : Colors.orange,
              ),
            ),
            title: Text(co['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Registered: ${co['created_at']?.toString().split('T')[0] ?? 'N/A'}"),
            trailing: const Icon(Icons.more_vert),
            onTap: () => _showCompanyActions(co),
          ),
        );
      },
    );
  }

  void _showCompanyActions(Map co) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 15),
            Text(co['name'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            
            // Approval Option
            if (!co['is_approved'])
              ListTile(
                leading: const Icon(Icons.verified_user, color: Colors.green),
                title: const Text("Approve Company"),
                onTap: () async {
                  Navigator.pop(context); // Close bottom sheet
                  await CompanyService.approveCompany(co['id']);
                  loadData(); // Refresh list
                },
              ),

            // Invite Option
            ListTile(
              leading: const Icon(Icons.mail_outline, color: Colors.blue),
              title: const Text("Send Admin Invite"),
              subtitle: const Text("Create access for company owner"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(
                  context, 
                  "/create-invite", 
                  arguments: co['id']
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}