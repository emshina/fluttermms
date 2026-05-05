void handleApprove(int id) async {
  bool success = await CompanyService.approveCompany(id);
  if (success) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Company Approved!")),
    );
    // Refresh UI
  }
}

// ... inside your build method ...
ElevatedButton.icon(
  icon: const Icon(Icons.check),
  label: const Text("Approve Company"),
  onPressed: () => handleApprove(company['id']),
),
ElevatedButton.icon(
  icon: const Icon(Icons.mail),
  label: const Text("Generate Admin Invite"),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreateAdminInviteScreen(companyId: company['id']),
      ),
    );
  },
),