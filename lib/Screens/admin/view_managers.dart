import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class ViewManagersScreen extends StatefulWidget {
  const ViewManagersScreen({super.key});

  @override
  State<ViewManagersScreen> createState() => _ViewManagersScreenState();
}

class _ViewManagersScreenState extends State<ViewManagersScreen> {
  List managers = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchManagers();
  }

  void fetchManagers() async {
    setState(() => loading = true);
    try {
      final res = await AuthService.getManagers();
      setState(() {
        managers = res;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading managers: $e")),
      );
    }
  }

  void approveManager(int id) async {
    // Show a loading indicator
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Approving manager...")),
    );

    // Replace with your actual API call in AuthService
    final success = await AuthService.approveManager(id);

    if (success) {
      fetchManagers(); // Refresh the list
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to approve manager.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Company Managers")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : managers.isEmpty
              ? const Center(child: Text("No managers found."))
              : ListView.builder(
                  itemCount: managers.length,
                  itemBuilder: (context, index) {
                    final m = managers[index];
                    final bool isApproved = m["is_approved"] ?? false;
                    final bool isInvited = m["is_invited"] ?? false;

                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        isThreeLine: true,
                        leading: const CircleAvatar(child: Icon(Icons.person)),
                        title: Text(m["name"] ?? "Unknown"),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(m["email"] ?? ""),
                            const SizedBox(height: 4),
                            // 🔥 STATUS BADGE
                            Text(
                              isApproved
                                  ? "Status: Active"
                                  : isInvited
                                      ? "Status: Pending Setup"
                                      : "Status: Pending Approval",
                              style: TextStyle(
                                color: isApproved ? Colors.green : Colors.orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        // 🔥 APPROVAL BUTTON OR CHECKMARK
                        trailing: isApproved
                            ? const Icon(Icons.check_circle, color: Colors.green)
                            : ElevatedButton(
                                onPressed: () => approveManager(m["id"]),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text("Approve"),
                              ),
                      ),
                    );
                  },
                ),
    );
  }
}
