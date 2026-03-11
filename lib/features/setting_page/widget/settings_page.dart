import 'package:ecommerce_app/core/providers/app_provider.dart';
import 'package:ecommerce_app/features/orders/my_orders.dart';
import 'package:ecommerce_app/features/profile_page/widget/account_info.dart';
import 'package:ecommerce_app/features/profile_page/widget/edit_profile.dart';
import 'package:ecommerce_app/features/setting_page/widget/language_page.dart';
import 'package:ecommerce_app/features/setting_page/widget/notification_page.dart';
import 'package:ecommerce_app/features/support/contact_us.dart';
import 'package:ecommerce_app/features/support/privacy_policy.dart';
import 'package:ecommerce_app/features/wishlist/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: appProvider.userPhoto.startsWith('http')
                        ? NetworkImage(appProvider.userPhoto)
                        : AssetImage(appProvider.userPhoto) as ImageProvider,
                    radius: 35,
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appProvider.userName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        appProvider.userEmail,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.edit_outlined,
                      color: Color(0xFF6055D8),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfilePage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const Divider(),
            _buildSectionHeader("Personal Info"),
            _buildSettingTile(Icons.person_outline, "Account Info", () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AccountInfoPage(),
                ),
              );
            }),
            _buildSettingTile(Icons.shopping_bag_outlined, "My Orders", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyOrdersPage()),
              );
            }),
            _buildSettingTile(Icons.favorite_outline, "My Wishlist", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const WishlistPage()),
              );
            }),
            const Divider(),
            _buildSectionHeader("App Settings"),
            _buildSettingTile(
              Icons.notifications_none_outlined,
              "Notification",
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationPage(),
                  ),
                );
              },
            ),
            _buildSettingTile(Icons.language_outlined, "Language", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LanguagePage()),
              );
            }),
            _buildSettingTile(Icons.privacy_tip_outlined, "Privacy Policy", () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PrivacyPolicyPage(),
                ),
              );
            }),
            _buildSettingTile(Icons.help_outline, "Help Center", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ContactUsPage()),
              );
            }),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "Log Out",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.grey.shade50,
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
}

// Keep a placeholder for profileCards if needed but ideally we use the new structure
Widget profileCards({
  required IconData icon1,
  required String title,
  IconData? icon2,
  VoidCallback? onTap,
}) {
  return ListTile(
    leading: Icon(icon1),
    title: Text(title),
    trailing: Icon(icon2),
    onTap: onTap,
  );
}
