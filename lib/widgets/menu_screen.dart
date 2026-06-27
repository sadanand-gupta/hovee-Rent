import 'package:flutter/material.dart';

import 'mascot_avatar.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  static const _navy = Color(0xFF182B6B);
  static const _orange = Color(0xFFF5A623);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: _navy,
              child: Row(
                children: [
                  const MascotAvatar(size: 56),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Perumal Sp',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'ID : 172052121178',
                          style: TextStyle(
                            color: _orange,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: const [
                  _MenuTile(icon: Icons.home_outlined, label: 'Home'),
                  _MenuTile(icon: Icons.person_outline, label: 'My Profile'),
                  _MenuTile(icon: Icons.description_outlined, label: 'Requests'),
                  _MenuTile(icon: Icons.edit_note_outlined, label: 'Enrollment'),
                  _MenuTile(icon: Icons.star_border, label: 'Ratings'),
                  _MenuTile(icon: Icons.confirmation_num_outlined, label: 'Plans'),
                  Divider(),
                  _MenuTile(icon: Icons.help_outline, label: 'Help & Support'),
                  _MenuTile(icon: Icons.settings_outlined, label: 'Settings'),
                  _MenuTile(icon: Icons.logout, label: 'Logout'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  static const _navy = Color(0xFF182B6B);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: _navy),
      title: Text(
        label,
        style: const TextStyle(color: _navy, fontWeight: FontWeight.w600),
      ),
      onTap: () => Navigator.of(context).pop(),
    );
  }
}
