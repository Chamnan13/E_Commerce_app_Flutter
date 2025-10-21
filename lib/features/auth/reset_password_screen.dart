// import 'package:flutter/material.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import 'sign_in_screen.dart';

// class ResetPasswordScreen extends StatefulWidget {
//   final String email;

//   const ResetPasswordScreen({super.key, required this.email});

//   @override
//   State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
// }

// class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
//   final newPasswordController = TextEditingController();

//   Future<void> _resetPassword() async {
//     final db = await openDatabase(
//       join(await getDatabasesPath(), 'user_database.db'),
//     );

//     await db.update(
//       'users',
//       {'password': newPasswordController.text},
//       where: 'email = ?',
//       whereArgs: [widget.email],
//     );

//     ScaffoldMessenger.of(context as BuildContext).showSnackBar(
//       const SnackBar(content: Text("Password reset successful.")),
//     );

//     Navigator.pushReplacement(
//       context as BuildContext,
//       MaterialPageRoute(builder: (_) => const LoginScreen()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[300],
//       appBar: AppBar(title: Text("Reset Password")),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Text(
//               "Enter new password for ${LoginScreen()}",
//               //${}
//               style: TextStyle(fontSize: 18),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               controller: newPasswordController,
//               obscureText: true,
//               decoration: InputDecoration(
//                 hintText: "New Password",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _resetPassword,
//               child: Text("Reset Password"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   }
