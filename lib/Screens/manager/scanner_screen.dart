import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../services/auth_service.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  _ScannerScreenState createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool isScanning = true;

  void onScan(String code, int mealId) async {
    if (!isScanning) return;
    setState(() => isScanning = false); // Pause scanner

    // Show a "Processing" dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    // Call API (Using Kitchen ID 1 as a placeholder - you can select this later)
    final res = await AuthService.validateScan(
      empCode: code,
      mealTypeId: mealId,
      kitchenId: 1, 
    );

    Navigator.pop(context); // Close loading dialog

    // Show Result Overlay
    _showResult(res);
  }

  void _showResult(Map res) {
    bool success = res.containsKey("message");
    
    showModalBottomSheet(
      context: context,
      backgroundColor: success ? Colors.green : Colors.red,
      builder: (context) => Container(
        height: 250,
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(success ? Icons.check_circle : Icons.error, size: 80, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              success ? "APPROVED" : "REJECTED",
              style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
            ),
            Text(
              success ? "${res['employee']} - ${res['meal']}" : res['error'],
              style: const TextStyle(color: Colors.white),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() => isScanning = true); // Resume scanner
              },
              child: const Text("Next Scan"),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mealId = ModalRoute.of(context)!.settings.arguments as int;

    return Scaffold(
      appBar: AppBar(title: const Text("Scan Employee QR")),
      body: MobileScanner(
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          if (barcodes.isNotEmpty) {
            onScan(barcodes.first.rawValue ?? "", mealId);
          }
        },
      ),
    );
  }
}