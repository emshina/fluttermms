// import 'package:flutter/material.dart';
// import 'screens/login_screen.dart';
// import 'screens/admin/admin_dashboard.dart'; // Make sure this path exists
// import 'screens/admin/create_manager.dart';   // Make sure this path exists
// import 'screens/admin/view_managers.dart';   // Make sure this path exists
// import 'screens/admin/create_department.dart';   // Make sure this path exists
// import 'screens/admin/edit_department.dart';   // Make sure this path exists
// import 'screens/admin/departments_list.dart';   // Make sure this path exists
// import 'screens/admin/create_kitchen.dart';   // Make sure this path exists
// import 'screens/admin/kitchens_list.dart';   // Make sure this path exists
// import 'screens/admin/edit_kitchen.dart';   // Make sure this path exists
// import 'screens/admin/create_meal.dart';   // Make sure this path exists
// import 'screens/admin/meals_list.dart';   // Make sure this path exists
// import 'screens/admin/edit_meal.dart';   // Make sure this path exists
// import 'screens/manager/create_employee.dart';   // Make sure this path exists
// import 'screens/manager/employees_list.dart';   // Make sure this path exists
// import 'screens/manager/edit_employee.dart';   // Make sure this path exists
// import 'screens/auth/accept_invite_screen.dart';
// import 'screens/manager/manager_dashboard.dart';
// import 'screens/manager/manager_select_meal.dart';
// import 'screens/manager/scanner_screen.dart';

// void main() => runApp(const MealSystemApp());

// class MealSystemApp extends StatelessWidget {
//   const MealSystemApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
//       initialRoute: '/login',
//       routes: {
//         '/login': (context) => LoginScreen(),
//         '/admin-dashboard': (context) => AdminDashboard(),
//         '/create-manager': (context) => CreateManagerScreen(),
//         '/view-managers': (context) => const ViewManagersScreen(),
//         '/create-department': (_) => CreateDepartmentScreen(),
//         '/edit-department': (context) => EditDepartmentScreen(),
//         '/departments-list': (context) => DepartmentListScreen(),
//         '/create-kitchen': (context) => const CreateKitchenScreen(),
//         '/create-kitchen': (_) => CreateKitchenScreen(),
//         // main.dart routes:
//         '/kitchens': (context) => KitchenListScreen(),
//         // '/create-kitchen': (context) => const CreateKitchenScreen(),
//         '/edit-kitchen': (context) => EditKitchenScreen(),
//         '/create-employee': (context) => const CreateEmployeeScreen(),
//         '/employees-list': (context) => EmployeesListScreen(),
//         '/edit-employee': (context) => const EditEmployeeScreen(),
//         '/create-meal': (_) => CreateMealScreen(),
//         // '/create-meal': (_) => CreateMealScreen(),
//         '/meals': (context) => MealsListScreen(),
//         '/edit-meal': (context) => const EditMealScreen(),
//         '/accept-invite': (context) => AcceptInviteScreen(),
//         '/manager-dashboard': (context) => const ManagerDashboard(),
//         '/select-meal': (context) => SelectMealScreen(), // The middle step
//         '/scanner': (context) => const ScannerScreen(),
//         '/company-signup': (context) => CompanySignupScreen(),
//         '/system-dashboard': (context) => const SystemAdminDashboard(),
//         '/create-invite': (context) {
//           // This extracts the companyId passed via Navigator.pushNamed
//           final int companyId = ModalRoute.of(context)!.settings.arguments as int;
//           return CreateAdminInviteScreen(companyId: companyId);
//         },
//         '/invite-setup': (context) => const InviteSetupScreen(),
//       },
//     );
//   }
// }



import 'package:flutter/material.dart';

// --- Auth & Onboarding ---
import 'screens/login_screen.dart';
import 'screens/auth/accept_invite_screen.dart';
import 'screens/auth/invite_setup.dart';
import 'screens/auth/company_signup.dart';
import 'screens/auth/token_entry_screen.dart'; // Ensure this exists

// --- System Admin (SaaS Level) ---
import 'screens/system_admin/system_dashboard.dart';
import 'screens/system_admin/create_admin_invite_screen.dart';

// --- Company Admin (Tenant Level) ---
import 'screens/admin/admin_dashboard.dart';
import 'screens/admin/create_manager.dart';
import 'screens/admin/view_managers.dart';
import 'screens/admin/create_department.dart';
import 'screens/admin/edit_department.dart';
import 'screens/admin/departments_list.dart';
import 'screens/admin/create_kitchen.dart';
import 'screens/admin/kitchens_list.dart';
import 'screens/admin/edit_kitchen.dart';
import 'screens/admin/create_meal.dart';
import 'screens/admin/meals_list.dart';
import 'screens/admin/edit_meal.dart';

// --- Manager (Site Level) ---
import 'screens/manager/manager_dashboard.dart';
import 'screens/manager/create_employee.dart';
import 'screens/manager/employees_list.dart';
import 'screens/manager/edit_employee.dart';
import 'screens/manager/manager_select_meal.dart';
import 'screens/manager/scanner_screen.dart';

void main() => runApp(const MealSystemApp());

class MealSystemApp extends StatelessWidget {
  const MealSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meal Management System',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      initialRoute: '/login',
      routes: {
        // --- Authentication & Setup ---
        '/login': (context) => const LoginScreen(),
        '/company-signup': (context) => CompanySignupScreen(),
        '/token-entry': (context) => const TokenEntryScreen(),
        
        // This is the one that was causing the error:
        '/invite-setup': (context) {
          final String token = ModalRoute.of(context)!.settings.arguments as String;
          return InviteSetupScreen(token: token);
        },
        
        '/accept-invite': (context) => AcceptInviteScreen(),

        // --- System Admin Dashboard ---
        '/system-dashboard': (context) => const SystemAdminDashboard(),
        '/create-invite': (context) {
          final int companyId = ModalRoute.of(context)!.settings.arguments as int;
          return CreateAdminInviteScreen(companyId: companyId);
        },

        // --- Company Admin Dashboard ---
        '/admin-dashboard': (context) => AdminDashboard(),
        '/create-manager': (context) => CreateManagerScreen(),
        '/view-managers': (context) => const ViewManagersScreen(),
        '/departments-list': (context) => DepartmentListScreen(),
        '/create-department': (_) => CreateDepartmentScreen(),
        '/edit-department': (context) => EditDepartmentScreen(),
        '/kitchens': (context) => KitchenListScreen(),
        '/create-kitchen': (context) => const CreateKitchenScreen(),
        '/edit-kitchen': (context) => EditKitchenScreen(),
        '/meals': (context) => MealsListScreen(),
        '/create-meal': (_) => CreateMealScreen(),
        '/edit-meal': (context) => const EditMealScreen(),

        // --- Manager Dashboard & Scanning ---
        '/manager-dashboard': (context) => const ManagerDashboard(),
        '/employees-list': (context) => EmployeesListScreen(),
        '/create-employee': (context) => const CreateEmployeeScreen(),
        '/edit-employee': (context) => const EditEmployeeScreen(),
        '/select-meal': (context) => SelectMealScreen(), 
        '/scanner': (context) => const ScannerScreen(),
      },
    );
  }
}