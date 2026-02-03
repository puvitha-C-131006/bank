// import 'package:flutter/material.dart';
// import '../utils/idle_timeout_wrapper.dart';
// import '../utils/auth_storage.dart';
// import 'login_screen.dart';

// class DashboardScreen extends StatelessWidget {
//   const DashboardScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return IdleTimeoutWrapper(
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Dashboard'),
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.logout),
//               onPressed: () async {
//                 await AuthStorage.clear();
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (_) => const LoginScreen()),
//                   (_) => false,
//                 );
//               },
//             )
//           ],
//         ),
//         body: const Center(child: Text('Welcome to Dashboard')),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';

// import '../constants/app_colors.dart';
// import '../utils/idle_timeout_wrapper.dart';
// import '../utils/auth_storage.dart';
// import '../screens/login_screen.dart';
// import '../widgets/customer_drawer.dart';

// class DashboardScreen extends StatelessWidget {
//   const DashboardScreen({super.key});

//   void _logout(BuildContext context) async {
//     await AuthStorage.clear();
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginScreen()),
//       (_) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return IdleTimeoutWrapper(
//       child: Scaffold(
//         drawer: const CustomerDrawer(), // ☰ MENU

//         appBar: AppBar(
//           backgroundColor: AppColors.primary,
//           title: const Text('Dashboard'),
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.logout),
//               onPressed: () => _logout(context),
//             ),
//           ],
//         ),

//         body: const Center(
//           child: Text(
//             'Dashboard Content',
//             style: TextStyle(fontSize: 18),
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import '../constants/app_colors.dart';
// import '../widgets/customer_drawer.dart';
// import '../utils/idle_timeout_wrapper.dart';
// import '../utils/auth_storage.dart';
// import 'login_screen.dart';

// class DashboardScreen extends StatelessWidget {
//   const DashboardScreen({super.key});

//   void _logout(BuildContext context) async {
//     await AuthStorage.clear();
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginScreen()),
//       (route) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return IdleTimeoutWrapper(
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: AppColors.primary,
//           title: const Text('Dashboard'),
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.logout),
//               onPressed: () => _logout(context),
//             ),
//           ],
//         ),

//         drawer: const CustomerDrawer(),

//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [

//               // 🔹 ACCOUNT BALANCE CARD (TOP)
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(18),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF35C6B3),
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       'Prem',
//                       style: TextStyle(color: Colors.white70),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       '₹ 50,800.00',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: 6),
//                     Text(
//                       'Savings Account',
//                       style: TextStyle(color: Colors.white70),
//                     ),
//                     Text(
//                       'Account No: 6529602424',
//                       style: TextStyle(color: Colors.white70),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 24),

//               // 🔹 MONEY TRANSFER
//               const Text(
//                 'Money Transfer',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 14),

//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   _DashboardIcon(icon: Icons.swap_horiz, label: 'InPay'),
//                   _DashboardIcon(icon: Icons.account_balance, label: 'Other Bank'),
//                   _DashboardIcon(icon: Icons.flight, label: 'Remittance'),
//                 ],
//               ),

//               const SizedBox(height: 28),

//               // 🔹 QUICK ACTIONS
//               const Text(
//                 'Quick Actions',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 14),

//               GridView.count(
//                 crossAxisCount: 3,
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 mainAxisSpacing: 16,
//                 crossAxisSpacing: 16,
//                 children: const [
//                   _DashboardIcon(icon: Icons.people, label: 'Beneficiaries'),
//                   _DashboardIcon(icon: Icons.phone_android, label: 'Mobile Topup'),
//                   _DashboardIcon(icon: Icons.receipt_long, label: 'Transactions'),
//                   _DashboardIcon(icon: Icons.credit_card, label: 'Cards'),
//                   _DashboardIcon(icon: Icons.account_balance_wallet, label: 'Accounts'),
//                   _DashboardIcon(icon: Icons.security, label: 'Insurance'),
//                 ],
//               ),

//               const SizedBox(height: 30),

//               // 🔹 CURRENCY CONVERTER
//               const Text(
//                 'Currency Converter',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 14),

//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade100,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   children: const [
//                     TextField(
//                       decoration: InputDecoration(
//                         labelText: 'Amount',
//                         border: OutlineInputBorder(),
//                       ),
//                     ),
//                     SizedBox(height: 12),
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: null,
//                         child: Text('Convert'),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // 🔹 ICON WIDGET
// class _DashboardIcon extends StatelessWidget {
//   final IconData icon;
//   final String label;

//   const _DashboardIcon({
//     required this.icon,
//     required this.label,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         CircleAvatar(
//           radius: 26,
//           backgroundColor: AppColors.primary.withOpacity(0.15),
//           child: Icon(icon, color: AppColors.primary),
//         ),
//         const SizedBox(height: 6),
//         Text(label, style: const TextStyle(fontSize: 12)),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/customer_drawer.dart';
import '../utils/idle_timeout_wrapper.dart';
import '../utils/auth_storage.dart';
import '../services/api_services.dart';
import '../models/account.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<Account> accountFuture;

  @override
  void initState() {
    super.initState();
    accountFuture = ApiService().fetchAccount();
  }

  void _logout(BuildContext context) async {
    await AuthStorage.clear();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IdleTimeoutWrapper(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text('Dashboard'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => _logout(context),
            ),
          ],
        ),

        drawer: const CustomerDrawer(),

        body: FutureBuilder<Account>(
          future: accountFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error}',
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            final account = snapshot.data!;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // 🔹 ACCOUNT BALANCE CARD
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF35C6B3),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          account.customerName,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '₹ ${account.balance.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          account.accountType,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        Text(
                          'Account No: ${account.accountNumber}',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // 🔹 MONEY TRANSFER
                  const Text(
                    'Money Transfer',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      _DashboardIcon(icon: Icons.swap_horiz, label: 'InPay'),
                      _DashboardIcon(icon: Icons.account_balance, label: 'Other Bank'),
                      _DashboardIcon(icon: Icons.flight, label: 'Remittance'),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // 🔹 QUICK ACTIONS
                  const Text(
                    'Quick Actions',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),

                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: const [
                      _DashboardIcon(icon: Icons.people, label: 'Beneficiaries'),
                      _DashboardIcon(icon: Icons.phone_android, label: 'Mobile Topup'),
                      _DashboardIcon(icon: Icons.receipt_long, label: 'Transactions'),
                      _DashboardIcon(icon: Icons.credit_card, label: 'Cards'),
                      _DashboardIcon(icon: Icons.account_balance_wallet, label: 'Accounts'),
                      _DashboardIcon(icon: Icons.security, label: 'Insurance'),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // 🔹 CURRENCY CONVERTER (UI ONLY)
                  const Text(
                    'Currency Converter',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: const [
                        TextField(
                          decoration: InputDecoration(
                            labelText: 'Amount',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: null,
                            child: Text('Convert'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// 🔹 REUSABLE ICON WIDGET
class _DashboardIcon extends StatelessWidget {
  final IconData icon;
  final String label;

  const _DashboardIcon({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: AppColors.primary.withOpacity(0.15),
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

