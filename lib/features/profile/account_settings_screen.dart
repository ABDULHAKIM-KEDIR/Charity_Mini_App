import 'package:flutter/material.dart';
import '../../core/constants.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Account Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: AppConstants.primaryColor,
              ),
              title: const Text('Edit Profile'),
              subtitle: const Text('Change your name and contact info'),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Edit Profile (not implemented)'),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(
                Icons.lock_outline,
                color: AppConstants.primaryColor,
              ),
              title: const Text('Change Password'),
              subtitle: const Text('Update your account password'),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Change Password (not implemented)'),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(
                Icons.privacy_tip_outlined,
                color: AppConstants.primaryColor,
              ),
              title: const Text('Privacy Settings'),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Privacy Settings (not implemented)'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
