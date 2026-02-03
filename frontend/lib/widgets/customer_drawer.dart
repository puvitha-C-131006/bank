// import 'package:flutter/material.dart';
// import '../constants/app_colors.dart';
// import '../screens/dashboard_screen.dart';
// import '../screens/login_screen.dart';

// class CustomerDrawer extends StatelessWidget {
//   const CustomerDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Column(
//         children: [
//           // HEADER (Customer Info)
//           UserAccountsDrawerHeader(
//             decoration: const BoxDecoration(
//               color: AppColors.primary,
//             ),
//             accountName: const Text(
//               'Prem', // later from API
//               style: TextStyle(fontSize: 18),
//             ),
//             accountEmail: const Text('9363053033'),
//             currentAccountPicture: const CircleAvatar(
//               backgroundColor: Colors.white,
//               child: Text(
//                 'P',
//                 style: TextStyle(
//                   fontSize: 26,
//                   color: AppColors.primary,
//                 ),
//               ),
//             ),
//           ),

//           // MY PROFILE
//           ListTile(
//             leading: const Icon(Icons.person),
//             title: const Text('My Profile'),
//             onTap: () {
//               Navigator.pop(context);
//               _showProfileDialog(context);
//             },
//           ),

//           // DASHBOARD
//           ListTile(
//             leading: const Icon(Icons.dashboard),
//             title: const Text('Dashboard'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => const DashboardScreen(),
//                 ),
//               );
//             },
//           ),

//           const Divider(),

//           // LOGOUT
//           ListTile(
//             leading: const Icon(Icons.logout, color: Colors.red),
//             title: const Text(
//               'Logout',
//               style: TextStyle(color: Colors.red),
//             ),
//             onTap: () {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => const LoginScreen()),
//                 (_) => false,
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   // SIMPLE PROFILE POPUP
//   void _showProfileDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text('My Profile'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: const [
//             ListTile(
//               leading: Icon(Icons.person),
//               title: Text('Name'),
//               subtitle: Text('Prem'),
//             ),
//             ListTile(
//               leading: Icon(Icons.phone),
//               title: Text('Mobile'),
//               subtitle: Text('9363053033'),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Close'),
//           )
//         ],
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import '../constants/app_colors.dart';
// import '../screens/dashboard_screen.dart';
// import '../screens/login_screen.dart';
// import '../utils/auth_storage.dart';

// class CustomerDrawer extends StatelessWidget {
//   final String customerName;
//   final String mobile;

//   const CustomerDrawer({
//     super.key,
//     required this.customerName,
//     required this.mobile,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Column(
//         children: [
//           // 🔹 HEADER (Customer Info)
//           UserAccountsDrawerHeader(
//             decoration: const BoxDecoration(
//               color: AppColors.primary,
//             ),
//             accountName: Text(
//               customerName,
//               style: const TextStyle(fontSize: 18),
//             ),
//             accountEmail: Text(mobile),
//             currentAccountPicture: CircleAvatar(
//               backgroundColor: Colors.white,
//               child: Text(
//                 customerName.isNotEmpty
//                     ? customerName[0].toUpperCase()
//                     : '',
//                 style: const TextStyle(
//                   fontSize: 26,
//                   color: AppColors.primary,
//                 ),
//               ),
//             ),
//           ),

//           // 🔹 MY PROFILE
//           ListTile(
//             leading: const Icon(Icons.person),
//             title: const Text('My Profile'),
//             onTap: () {
//               Navigator.pop(context);
//               _showProfileDialog(context);
//             },
//           ),

//           // 🔹 DASHBOARD
//           ListTile(
//             leading: const Icon(Icons.dashboard),
//             title: const Text('Dashboard'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => const DashboardScreen(),
//                 ),
//               );
//             },
//           ),

//           const Divider(),

//           // 🔹 LOGOUT
//           ListTile(
//             leading: const Icon(Icons.logout, color: Colors.red),
//             title: const Text(
//               'Logout',
//               style: TextStyle(color: Colors.red),
//             ),
//             onTap: () async {
//               await AuthStorage.clear(); // ✅ clear JWT
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => const LoginScreen(),
//                 ),
//                 (_) => false,
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   // 🔹 PROFILE POPUP
//   void _showProfileDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text('My Profile'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               leading: const Icon(Icons.person),
//               title: const Text('Name'),
//               subtitle: Text(customerName),
//             ),
//             ListTile(
//               leading: const Icon(Icons.phone),
//               title: const Text('Mobile'),
//               subtitle: Text(mobile),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Close'),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../screens/dashboard_screen.dart';
import '../screens/login_screen.dart';
import '../services/api_services.dart';
import '../models/profile_header.dart';

class CustomerDrawer extends StatelessWidget {
  const CustomerDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: FutureBuilder<ProfileHeader>(
        future: ApiService().fetchProfileHeader(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Failed to load profile'));
          }

          final profile = snapshot.data!;

          return Column(
            children: [
              // 🔹 HEADER
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                ),
                accountName: Text(
                  profile.fullName,
                  style: const TextStyle(fontSize: 18),
                ),
                accountEmail: Text(profile.mobile),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    profile.fullName[0].toUpperCase(),
                    style: const TextStyle(
                      fontSize: 26,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),

              // 🔹 MY PROFILE
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('My Profile'),
                onTap: () {
                  Navigator.pop(context);
                  _showProfileDialog(context, profile);
                },
              ),

              // 🔹 DASHBOARD
              ListTile(
                leading: const Icon(Icons.dashboard),
                title: const Text('Dashboard'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DashboardScreen(),
                    ),
                  );
                },
              ),

              const Divider(),

              // 🔹 LOGOUT
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  'Logout',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  // 🔹 PROFILE POPUP
  void _showProfileDialog(BuildContext context, ProfileHeader profile) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('My Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Name'),
              subtitle: Text(profile.fullName),
            ),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Mobile'),
              subtitle: Text(profile.mobile),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}