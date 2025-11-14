import 'package:ehco_app/pages/auth/login_page.dart';
import 'package:ehco_app/services/firebase_service.dart';
import 'package:ehco_app/utils/custom_page_route.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Notification toggles
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _newContentNotifications = true;
  bool _darkMode = true; // Default to dark mode since your app uses dark theme

  // Firebase service for authentication
  final FirebaseService _firebaseService = FirebaseService();

  // Loading state for logout
  bool _isLoggingOut = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Settings",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Account Section
          _buildSectionHeader("Account"),
          _buildSettingItem(
            title: "Account Information",
            icon: Icons.person_outline,
            onTap: () {
              // Navigate to account info page
            },
            showArrow: true,
          ),
          _buildSettingItem(
            title: "Change Password",
            icon: Icons.lock_outline,
            onTap: () {
              // Navigate to change password page
            },
            showArrow: true,
          ),
          _buildSettingItem(
            title: "Connected Accounts",
            icon: Icons.link,
            onTap: () {
              // Navigate to connected accounts page
            },
            showArrow: true,
          ),
          const SizedBox(height: 24),

          // Notifications Section
          _buildSectionHeader("Notifications"),
          _buildSwitchItem(
            title: "Push Notifications",
            value: _pushNotifications,
            onChanged: (value) {
              setState(() {
                _pushNotifications = value;
              });
            },
          ),
          _buildSwitchItem(
            title: "Email Notifications",
            value: _emailNotifications,
            onChanged: (value) {
              setState(() {
                _emailNotifications = value;
              });
            },
          ),
          _buildSwitchItem(
            title: "New Content Alerts",
            value: _newContentNotifications,
            onChanged: (value) {
              setState(() {
                _newContentNotifications = value;
              });
            },
          ),
          const SizedBox(height: 24),

          // Appearance Section
          _buildSectionHeader("Appearance"),
          _buildSwitchItem(
            title: "Dark Mode",
            value: _darkMode,
            onChanged: (value) {
              setState(() {
                _darkMode = value;
              });
              // Here you would implement theme switching logic
            },
          ),
          _buildSettingItem(
            title: "Text Size",
            icon: Icons.text_fields,
            onTap: () {
              // Navigate to text size settings
            },
            showArrow: true,
          ),
          const SizedBox(height: 24),

          // Privacy & Security
          _buildSectionHeader("Privacy & Security"),
          _buildSettingItem(
            title: "Privacy Settings",
            icon: Icons.privacy_tip_outlined,
            onTap: () {
              // Navigate to privacy settings
            },
            showArrow: true,
          ),
          _buildSettingItem(
            title: "Data Usage",
            icon: Icons.data_usage,
            onTap: () {
              // Navigate to data usage settings
            },
            showArrow: true,
          ),
          _buildSettingItem(
            title: "Blocked Accounts",
            icon: Icons.block,
            onTap: () {
              // Navigate to blocked accounts
            },
            showArrow: true,
          ),
          const SizedBox(height: 24),

          // About & Help
          _buildSectionHeader("About & Help"),
          _buildSettingItem(
            title: "FAQ",
            icon: Icons.help_outline,
            onTap: () {
              // Navigate to FAQ
            },
            showArrow: true,
          ),
          _buildSettingItem(
            title: "Terms of Service",
            icon: Icons.description_outlined,
            onTap: () {
              // Navigate to Terms of Service
            },
            showArrow: true,
          ),
          _buildSettingItem(
            title: "Privacy Policy",
            icon: Icons.policy_outlined,
            onTap: () {
              // Navigate to Privacy Policy
            },
            showArrow: true,
          ),
          _buildSettingItem(
            title: "App Version",
            icon: Icons.info_outline,
            subtitle: "1.0.0",
            onTap: null,
            showArrow: false,
          ),
          const SizedBox(height: 24),

          // Logout Button
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 16),
            width: double.infinity,
            child: ElevatedButton(
              onPressed:
                  _isLoggingOut
                      ? null
                      : () {
                        // Show confirmation dialog
                        _showLogoutConfirmationDialog();
                      },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child:
                  _isLoggingOut
                      ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                      : const Text(
                        "Logout",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
            ),
          ),

          // Delete Account Button
          Container(
            margin: const EdgeInsets.only(bottom: 32),
            width: double.infinity,
            child: TextButton(
              onPressed: () {
                // Handle account deletion
                _showDeleteAccountDialog();
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Delete Account",
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Show logout confirmation dialog
  void _showLogoutConfirmationDialog() {
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            backgroundColor: const Color(0xFF1A1A1A),
            title: const Text("Logout", style: TextStyle(color: Colors.white)),
            content: const Text(
              "Are you sure you want to logout?",
              style: TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  // First dismiss the dialog
                  Navigator.pop(dialogContext);

                  // Then perform logout
                  _performLogout();
                },
                child: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );
  }

  // Perform the actual logout
  void _performLogout() {
    // Set loading state
    setState(() {
      _isLoggingOut = true;
    });

    // Perform the Firebase signout
    _firebaseService
        .signOut()
        .then((_) {
          // Only navigate if still mounted
          if (mounted) {
            // Navigate to login page and clear stack
            Navigator.pushAndRemoveUntil(
              context,
              SlidePageRoute(
                page: LoginPage(),
                direction: SlideDirection.fromLeft,
              ),
              (route) => false,
            );
          }
        })
        .catchError((error) {
          // Only show error if still mounted
          if (mounted) {
            // Show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error signing out: ${error.toString()}'),
                backgroundColor: Colors.red,
              ),
            );

            // Reset loading state
            setState(() {
              _isLoggingOut = false;
            });
          }
        });
  }

  // Show delete account confirmation dialog
  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            backgroundColor: const Color(0xFF1A1A1A),
            title: const Text(
              "Delete Account",
              style: TextStyle(color: Colors.white),
            ),
            content: const Text(
              "This will permanently delete your account and all associated data. This action cannot be undone.",
              style: TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  // Perform account deletion
                  Navigator.pop(dialogContext); // Close dialog
                  // Implement account deletion logic
                },
                child: const Text(
                  "Delete Account",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Colors.grey[400],
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required String title,
    required IconData icon,
    required VoidCallback? onTap,
    String? subtitle,
    bool showArrow = true,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        subtitle,
                        style: TextStyle(color: Colors.grey[400], fontSize: 14),
                      ),
                    ),
                ],
              ),
            ),
            if (showArrow)
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 16,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchItem({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          Switch(value: value, onChanged: onChanged, activeColor: Colors.red),
        ],
      ),
    );
  }
}
