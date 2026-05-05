import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../services/auth_service.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final storage = const FlutterSecureStorage();

  bool isLoading = false;
  String message = "";

  void handleLogin() async {
    setState(() {
      isLoading = true;
      message = "";
    });

    final res = await AuthService.login(
      username: usernameController.text,
      password: passwordController.text,
    );

    setState(() {
      isLoading = false;
      if (res.containsKey("access")) {
        final token = res['access'];
        final userData = res['user'];
        final role = userData['role'];
        final tenantId = userData['tenant_id']?.toString() ?? "null";

        // Save session data
        saveSession(token, role, tenantId);

        // 🔥 UPDATED ROLE-BASED NAVIGATION
        if (role == 'system_admin') {
          Navigator.pushReplacementNamed(context, "/system-dashboard");
        } else if (role == 'admin' || role == 'company_admin') {
          Navigator.pushReplacementNamed(context, "/admin-dashboard");
        } else if (role == 'manager') {
          Navigator.pushReplacementNamed(context, "/manager-dashboard");
        } else {
          message = "Login Successful! Role: $role (Unauthorized Access)";
        }
      } else {
        // Handle errors from the backend
        message = res["error"] ?? res["detail"] ?? "Invalid credentials";
      }
    });
  }

  void saveSession(String token, String role, String tenantId) async {
    await storage.write(key: "token", value: token);
    await storage.write(key: "role", value: role);
    await storage.write(key: "tenant_id", value: tenantId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Meal System Login")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Icon(Icons.restaurant_menu, size: 80, color: Colors.blue),
              const SizedBox(height: 20),
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: "Email / Username",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 24),
              isLoading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: handleLogin,
                        child: const Text("Login"),
                      ),
                    ),
              const SizedBox(height: 20),
              
              // 🔥 UPDATED INVITE BUTTONS
              // TextButton(
              //   onPressed: () => Navigator.pushNamed(context, "/invite-setup"),
              //   child: const Text("Have an invite token? Set up account"),
              // ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, "/accept-invite"),
                child: const Text("Received an invite? Set up your password"),
              ),

              // Inside LoginScreen.dart
              // TextButton(
              //   onPressed: () => Navigator.pushNamed(context, "/token-entry"), // Go to entry screen first
              //   child: const Text("Have an invite token? Set up account"),
              // ),
  
              TextButton(
                onPressed: () => Navigator.pushNamed(context, "/token-entry"), 
                child: const Text("Have an invite token? Set up account"),
              ),

              // You can keep this one if you have a separate flow for general invites
              TextButton(
                onPressed: () => Navigator.pushNamed(context, "/company-signup"),
                child: const Text("Register your Company"),
              ),             
              const SizedBox(height: 20),
              if (message.isNotEmpty)
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: message.contains("Successful") ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
