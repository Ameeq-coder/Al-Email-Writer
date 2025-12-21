import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F5F9),
        elevation: 0,
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IN-APP PURCHASES Section
            const SectionHeader(title: 'IN-APP PURCHASES'),
            const SizedBox(height: 8),
            SettingsCard(
              children: [
                SettingsTile(
                  iconPath: 'assets/images/UpgradePremium.png',
                  iconColor: Colors.blue,
                  title: 'Upgrade Premium',
                  onTap: () {
                    // Handle upgrade premium
                  },
                ),
                const Divider(height: 1, thickness: 1),
                SettingsTile(
                  iconPath: 'assets/images/RestorePurchases.png',
                  iconColor: Colors.blue,
                  title: 'Restore Purchase',
                  onTap: () {
                    // Handle restore purchase
                  },
                ),
              ],
            ),

            const SizedBox(height: 24),

            // SPREAD THE WORD Section
            const SectionHeader(title: 'SPREAD THE WORD'),
            const SizedBox(height: 8),
            SettingsCard(
              children: [
                SettingsTile(
                  iconPath: 'assets/images/Rateus.png',
                  iconColor: Colors.blue,
                  title: 'Rate App',
                  onTap: () {
                    // Handle rate app
                  },
                ),
                const Divider(height: 1, thickness: 1),
                SettingsTile(
                  iconPath: 'assets/images/shareapp.png',
                  iconColor: Colors.blue,
                  title: 'Share App',
                  onTap: () {
                    // Handle share app
                  },
                ),
              ],
            ),

            const SizedBox(height: 24),

            // SUPPORT & PRIVACY Section
            const SectionHeader(title: 'SUPPORT & PRIVACY'),
            const SizedBox(height: 8),
            SettingsCard(
              children: [
                SettingsTile(
                  iconPath: 'assets/images/Emails.png',
                  iconColor: Colors.blue,
                  title: 'E-mail Us',
                  onTap: () {
                    // Handle email us
                  },
                ),
                const Divider(height: 1, thickness: 1),
                SettingsTile(
                  iconPath: 'assets/images/privacypolicy.png',
                  iconColor: Colors.blue,
                  title: 'Privacy Policy',
                  onTap: () {
                    // Handle privacy policy
                  },
                ),
                const Divider(height: 1, thickness: 1),
                SettingsTile(
                  iconPath: 'assets/images/Termsofuse.png',
                  iconColor: Colors.blue,
                  title: 'Terms of Use',
                  onTap: () {
                    // Handle terms of use
                  },
                  showArrow: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.grey[600],
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class SettingsCard extends StatelessWidget {
  final List<Widget> children;

  const SettingsCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }
}

class SettingsTile extends StatelessWidget {
  final String iconPath;
  final Color iconColor;
  final String title;
  final VoidCallback onTap;
  final bool showArrow;

  const SettingsTile({
    super.key,
    required this.iconPath,
    required this.iconColor,
    required this.title,
    required this.onTap,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            ImageIcon(
              AssetImage(iconPath),
              color: iconColor,
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            if (showArrow)
              Icon(
                Icons.chevron_right,
                color: Colors.grey[400],
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
