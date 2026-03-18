import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// SettingsPage - Beautiful settings page with static options
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _biometricEnabled = false;
  bool _locationEnabled = true;
  bool _autoBackupEnabled = true;
  String _selectedLanguage = 'English';
  String _selectedCurrency = 'USD';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Profile Card
            _buildProfileCard(context),
            const SizedBox(height: 32),

            // General Settings
            _buildSectionTitle('General'),
            const SizedBox(height: 16),
            _buildGeneralSettings(),
            const SizedBox(height: 32),

            // Notifications
            _buildSectionTitle('Notifications'),
            const SizedBox(height: 16),
            _buildNotificationSettings(),
            const SizedBox(height: 32),

            // Security & Privacy
            _buildSectionTitle('Security & Privacy'),
            const SizedBox(height: 16),
            _buildSecuritySettings(),
            const SizedBox(height: 32),

            // App Preferences
            _buildSectionTitle('App Preferences'),
            const SizedBox(height: 16),
            _buildAppPreferences(),
            const SizedBox(height: 32),

            // Support & About
            _buildSectionTitle('Support & About'),
            const SizedBox(height: 16),
            _buildSupportSettings(context),
            const SizedBox(height: 32),

            // Danger Zone
            _buildSectionTitle('Account'),
            const SizedBox(height: 16),
            _buildAccountSettings(context),
          ],
        ),
      ),
    );
  }

  /// Build profile card
  Widget _buildProfileCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue.shade600,
            Colors.purple.shade600,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Icon(
              Icons.person,
              size: 25,
              color: Colors.blue.shade600,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Rahul Kumar',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'rahul@gmail.com',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Premium Member',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => context.push('/profile'),
            icon: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// Build section title
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  /// Build general settings
  Widget _buildGeneralSettings() {
    return Column(
      children: [
        _buildSettingsTile(
          icon: Icons.language,
          title: 'Language',
          subtitle: _selectedLanguage,
          onTap: () => _showLanguageDialog(),
        ),
        _buildSettingsTile(
          icon: Icons.attach_money,
          title: 'Currency',
          subtitle: _selectedCurrency,
          onTap: () => _showCurrencyDialog(),
        ),
        _buildSwitchTile(
          icon: Icons.dark_mode,
          title: 'Dark Mode',
          subtitle: 'Enable dark theme',
          value: _darkModeEnabled,
          onChanged: (value) => setState(() => _darkModeEnabled = value),
        ),
        _buildSwitchTile(
          icon: Icons.location_on,
          title: 'Location Services',
          subtitle: 'Allow location access',
          value: _locationEnabled,
          onChanged: (value) => setState(() => _locationEnabled = value),
        ),
      ],
    );
  }

  /// Build notification settings
  Widget _buildNotificationSettings() {
    return Column(
      children: [
        _buildSwitchTile(
          icon: Icons.notifications,
          title: 'Push Notifications',
          subtitle: 'Receive push notifications',
          value: _notificationsEnabled,
          onChanged: (value) => setState(() => _notificationsEnabled = value),
        ),
        _buildSettingsTile(
          icon: Icons.email,
          title: 'Email Notifications',
          subtitle: 'Manage email preferences',
          onTap: () => _showSnackBar('Email notifications settings'),
        ),
        _buildSettingsTile(
          icon: Icons.sms,
          title: 'SMS Notifications',
          subtitle: 'Manage SMS preferences',
          onTap: () => _showSnackBar('SMS notifications settings'),
        ),
        _buildSettingsTile(
          icon: Icons.schedule,
          title: 'Notification Schedule',
          subtitle: 'Set quiet hours',
          onTap: () => _showSnackBar('Notification schedule settings'),
        ),
      ],
    );
  }

  /// Build security settings
  Widget _buildSecuritySettings() {
    return Column(
      children: [
        _buildSwitchTile(
          icon: Icons.fingerprint,
          title: 'Biometric Authentication',
          subtitle: 'Use fingerprint or face ID',
          value: _biometricEnabled,
          onChanged: (value) => setState(() => _biometricEnabled = value),
        ),
        _buildSettingsTile(
          icon: Icons.lock,
          title: 'Change Password',
          subtitle: 'Update your password',
          onTap: () => _showSnackBar('Change password'),
        ),
        _buildSettingsTile(
          icon: Icons.security,
          title: 'Two-Factor Authentication',
          subtitle: 'Add extra security',
          onTap: () => _showSnackBar('Two-factor authentication'),
        ),
        _buildSettingsTile(
          icon: Icons.privacy_tip,
          title: 'Privacy Settings',
          subtitle: 'Control your privacy',
          onTap: () => _showSnackBar('Privacy settings'),
        ),
      ],
    );
  }

  /// Build app preferences
  Widget _buildAppPreferences() {
    return Column(
      children: [
        _buildSwitchTile(
          icon: Icons.backup,
          title: 'Auto Backup',
          subtitle: 'Backup data automatically',
          value: _autoBackupEnabled,
          onChanged: (value) => setState(() => _autoBackupEnabled = value),
        ),
        _buildSettingsTile(
          icon: Icons.storage,
          title: 'Storage & Cache',
          subtitle: 'Manage app storage',
          onTap: () => _showSnackBar('Storage & cache settings'),
        ),
        _buildSettingsTile(
          icon: Icons.download,
          title: 'Download Preferences',
          subtitle: 'Set download options',
          onTap: () => _showSnackBar('Download preferences'),
        ),
        _buildSettingsTile(
          icon: Icons.sync,
          title: 'Sync Settings',
          subtitle: 'Manage data synchronization',
          onTap: () => _showSnackBar('Sync settings'),
        ),
      ],
    );
  }

  /// Build support settings
  Widget _buildSupportSettings(BuildContext context) {
    return Column(
      children: [
        _buildSettingsTile(
          icon: Icons.help,
          title: 'Help & Support',
          subtitle: 'Get help and support',
          onTap: () => _showSnackBar('Help & support'),
        ),
        _buildSettingsTile(
          icon: Icons.feedback,
          title: 'Send Feedback',
          subtitle: 'Share your feedback',
          onTap: () => _showSnackBar('Send feedback'),
        ),
        _buildSettingsTile(
          icon: Icons.star_rate,
          title: 'Rate App',
          subtitle: 'Rate us on app store',
          onTap: () => _showSnackBar('Rate app'),
        ),
        _buildSettingsTile(
          icon: Icons.info,
          title: 'About',
          subtitle: 'App version 1.0.0',
          onTap: () => _showAboutDialog(context),
        ),
      ],
    );
  }

  /// Build account settings
  Widget _buildAccountSettings(BuildContext context) {
    return Column(
      children: [
        _buildSettingsTile(
          icon: Icons.download,
          title: 'Export Data',
          subtitle: 'Download your data',
          onTap: () => _showSnackBar('Export data'),
        ),
        _buildSettingsTile(
          icon: Icons.delete_forever,
          title: 'Delete Account',
          subtitle: 'Permanently delete account',
          onTap: () => _showDeleteAccountDialog(context),
          isDestructive: true,
        ),
      ],
    );
  }

  /// Build settings tile
  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isDestructive
                ? Colors.red.withOpacity(0.1)
                : Colors.blue.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: isDestructive ? Colors.red.shade600 : Colors.blue.shade600,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: isDestructive ? Colors.red.shade600 : Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        tileColor: Colors.white,
      ),
    );
  }

  /// Build switch tile
  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.blue.shade600, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.blue.shade600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        tileColor: Colors.white,
      ),
    );
  }

  /// Show language dialog
  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption('English'),
            _buildLanguageOption('Spanish'),
            _buildLanguageOption('French'),
            _buildLanguageOption('German'),
            _buildLanguageOption('Hindi'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  /// Build language option
  Widget _buildLanguageOption(String language) {
    return ListTile(
      title: Text(language),
      leading: Radio<String>(
        value: language,
        groupValue: _selectedLanguage,
        onChanged: (value) {
          setState(() => _selectedLanguage = value!);
          Navigator.pop(context);
        },
      ),
    );
  }

  /// Show currency dialog
  void _showCurrencyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Currency'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildCurrencyOption('USD'),
            _buildCurrencyOption('EUR'),
            _buildCurrencyOption('GBP'),
            _buildCurrencyOption('INR'),
            _buildCurrencyOption('JPY'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  /// Build currency option
  Widget _buildCurrencyOption(String currency) {
    return ListTile(
      title: Text(currency),
      leading: Radio<String>(
        value: currency,
        groupValue: _selectedCurrency,
        onChanged: (value) {
          setState(() => _selectedCurrency = value!);
          Navigator.pop(context);
        },
      ),
    );
  }

  /// Show about dialog
  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Catalog App',
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: Colors.blue.shade600,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.shopping_bag,
          color: Colors.white,
          size: 32,
        ),
      ),
      children: [
        const Text('A beautiful catalog app built with Flutter.'),
        const SizedBox(height: 16),
        const Text('© 2026 Catalog App. All rights reserved.'),
      ],
    );
  }

  /// Show delete account dialog
  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
            ),
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar('Account deletion requested');
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  /// Show snack bar
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$message coming soon')),
    );
  }
}