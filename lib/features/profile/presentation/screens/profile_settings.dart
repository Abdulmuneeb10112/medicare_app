import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/core/providers/theme_provider.dart';
import 'package:medicare/core/widgets/common_widgets.dart';

class ProfileSettings extends StatefulWidget {
  const ProfileSettings({super.key});
  @override
  State<ProfileSettings> createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    return ScreenShell(
      title: 'Profile & Settings',
      child: PageBody(
        children: [
          InfoCard(
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: Color(0xFFEEF0FB),
                  child: Icon(Icons.person, size: 42, color: Color(0xFF5368D8)),
                ),
                SizedBox(height: 12),
                Text(
                  'Your Profile',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),
                Text('Manage your personal information'),
              ],
            ),
          ),
          const SectionTitle('Preferences'),
          InfoCard(
            child: Column(
              children: [
                SwitchListTile(
                  value: notifications,
                  onChanged: (value) => setState(() => notifications = value),
                  title: const Text('Notifications'),
                  secondary: const Icon(Icons.notifications_active_outlined),
                ),
                SwitchListTile(
                  value: themeProvider.isDarkMode,
                  onChanged: themeProvider.setDarkMode,
                  title: const Text('Dark Mode'),
                  secondary: const Icon(Icons.dark_mode_outlined),
                ),
              ],
            ),
          ),
          const SectionTitle('Account'),
          InfoCard(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: const Text('Personal Information'),
                  onTap: () => showDialog(
                    context: context,
                    builder: (_) => const AlertDialog(
                      title: Text('Personal Information'),
                      content: Text('Profile information is stored locally.'),
                    ),
                  ),
                ),
                const ListTile(
                  leading: Icon(Icons.privacy_tip_outlined),
                  title: Text('Privacy & Security'),
                ),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Exit profile'),
                  onTap: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/register',
                    (route) => false,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
