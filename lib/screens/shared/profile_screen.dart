import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/app_localizations.dart';
import 'edit_profile_screen.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.getString(context, 'profile')),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const EditProfileScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          if (authProvider.userProfile == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = authProvider.userProfile!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Profile Header
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        // Profile Image
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          backgroundImage: user.profileImageUrl.isNotEmpty
                              ? NetworkImage(user.profileImageUrl)
                              : null,
                          child: user.profileImageUrl.isEmpty
                              ? Icon(
                                  Icons.person,
                                  size: 50,
                                  color: Theme.of(context).colorScheme.primary,
                                )
                              : null,
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // User Name and Role
                        Text(
                          user.name,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            user.role,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        
                        if (user.farmName.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            user.farmName,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Profile Details
                Card(
                  child: Column(
                    children: [
                      _ProfileTile(
                        icon: Icons.email,
                        title: 'Email',
                        subtitle: user.email,
                      ),
                      _ProfileTile(
                        icon: Icons.phone,
                        title: 'Phone',
                        subtitle: user.phone,
                      ),
                      _ProfileTile(
                        icon: Icons.language,
                        title: 'Language',
                        subtitle: _getLanguageName(user.language),
                      ),
                      _ProfileTile(
                        icon: Icons.location_on,
                        title: 'Address',
                        subtitle: user.location.address.isNotEmpty 
                            ? user.location.address 
                            : 'No address provided',
                      ),
                      _ProfileTile(
                        icon: Icons.calendar_today,
                        title: 'Member Since',
                        subtitle: '${user.createdAt.day}/${user.createdAt.month}/${user.createdAt.year}',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Settings Section
                Card(
                  child: Column(
                    children: [
                      _SettingsTile(
                        icon: Icons.edit,
                        title: AppStrings.getString(context, 'edit_profile'),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const EditProfileScreen(),
                            ),
                          );
                        },
                      ),
                      _SettingsTile(
                        icon: Icons.language,
                        title: AppStrings.getString(context, 'change_language'),
                        onTap: () {
                          _showLanguageDialog(context, authProvider);
                        },
                      ),
                      _SettingsTile(
                        icon: Icons.settings,
                        title: AppStrings.getString(context, 'settings'),
                        onTap: () {
                          // TODO: Navigate to settings screen
                        },
                      ),
                      _SettingsTile(
                        icon: Icons.info,
                        title: AppStrings.getString(context, 'about'),
                        onTap: () {
                          _showAboutDialog(context);
                        },
                      ),
                      _SettingsTile(
                        icon: Icons.contact_support,
                        title: AppStrings.getString(context, 'contact_us'),
                        onTap: () {
                          // TODO: Navigate to contact screen
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Logout Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _showLogoutDialog(context, authProvider),
                    icon: const Icon(Icons.logout),
                    label: Text(AppStrings.getString(context, 'logout')),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  String _getLanguageName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'hi':
        return 'हिंदी';
      case 'kn':
        return 'ಕನ್ನಡ';
      default:
        return 'English';
    }
  }

  void _showLanguageDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: Update language preference
              },
            ),
            ListTile(
              title: const Text('हिंदी'),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: Update language preference
              },
            ),
            ListTile(
              title: const Text('ಕನ್ನಡ'),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: Update language preference
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: AppStrings.getString(context, 'app_title'),
      applicationVersion: '1.0.0',
      applicationLegalese: '© 2024 FarmGrid. All rights reserved.',
      children: [
        const Text('FarmGrid is a digital marketplace connecting farmers and buyers.'),
      ],
    );
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await authProvider.signOut();
              // Navigate to LoginScreen after logout
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
