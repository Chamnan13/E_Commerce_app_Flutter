import 'dart:io';
import 'package:e_commerce_app/model/user_model.dart';
import 'package:e_commerce_app/features/profile/profile_screen.dart';
import 'package:e_commerce_app/services/profile_services.dart';
import 'package:flutter/material.dart';

class PersonalScreen extends StatefulWidget {
  const PersonalScreen({super.key});

  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends State<PersonalScreen> {
  UserModel? profile;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() async {
    final data = await UserService.getUser();
    setState(() {
      profile = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),
            _buildSection([
              _buildTile(Icons.grid_view_rounded, 'Categories'),
              _buildTile(Icons.pie_chart_outline, 'Budget'),
              _buildTile(Icons.autorenew_outlined, 'Recurring'),
              _buildTile(Icons.currency_exchange, 'Currency'),
              _buildTile(Icons.alarm, 'Reminder'),
            ]),
            const SizedBox(height: 16),
            _buildSection([
              _buildTile(Icons.backup, 'Data Backup', iconColor: Colors.blue),
              _buildTile(
                Icons.lock_outline,
                'Passcode Lock',
                iconColor: Colors.red,
              ),
              _buildTile(
                Icons.upload_file,
                'Export Transaction',
                iconColor: Colors.pink,
              ),
              _buildTile(
                Icons.download_rounded,
                'Import Transaction',
                iconColor: Colors.lightBlue,
              ),
              _buildTile(
                Icons.delete_forever,
                'Clear Transaction',
                iconColor: Colors.redAccent,
              ),
            ]),
            const SizedBox(height: 16),
            _buildSection([_buildTile(Icons.settings, 'Setting')]),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        final updated = await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfileScreen()),
        );
        if (updated == true) _loadProfile();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[100],
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 22),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage:
                  profile?.imagePath!.isNotEmpty == true
                      ? FileImage(File(profile!.imagePath!))
                      : null,
              child:
                  profile?.imagePath!.isEmpty ?? true
                      ? const Icon(Icons.account_circle, size: 48)
                      : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                profile?.name ?? 'Login | SignUp',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, size: 26, color: Colors.black54),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(List<Widget> tiles) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(children: tiles),
    );
  }

  Widget _buildTile(IconData icon, String title, {Color? iconColor}) {
    return ListTile(
      leading: Icon(icon, color: iconColor ?? Colors.black),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        // Add your navigation logic here
      },
    );
  }
}
