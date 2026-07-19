import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../theme/spacing.dart';
import '../../widgets/custom_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Settings', leading: BackButton()),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text('Notifications'),
              subtitle: const Text('Receive association updates'),
              value: _notificationsEnabled,
              onChanged: (value) => setState(() => _notificationsEnabled = value),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('About App'),
                  subtitle: const Text('Prototype information'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showInfo(context, 'About App', AppStrings.appTagline),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Privacy Policy'),
                  subtitle: const Text('Local prototype privacy note'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showInfo(context, 'Privacy Policy', AppStrings.privacyPolicy),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Terms'),
                  subtitle: const Text('Prototype terms'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showInfo(context, 'Terms', AppStrings.terms),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Contact Association'),
                  subtitle: const Text('Phone and email'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showInfo(
                    context,
                    'Contact Association',
                    '${AppStrings.contactNumber}\n${AppStrings.contactEmail}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showInfo(BuildContext context, String title, String message) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
