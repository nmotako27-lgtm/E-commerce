import 'package:ecommerce_app/core/providers/app_provider.dart';
import 'package:ecommerce_app/core/utils/localization.dart';
import 'package:ecommerce_app/features/seller/seller_dashboard.dart';
import 'package:ecommerce_app/features/setting_page/widget/settings_page.dart';
import 'package:ecommerce_app/features/support/contact_us.dart';
import 'package:ecommerce_app/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 80.0, left: 20, right: 20),
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  final picker = ImagePicker();
                  final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                  if (image != null) {
                    try {
                      await appProvider.updateProfilePhoto(image);
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
                        );
                      }
                    }
                  }
                },
                child: CircleAvatar(
                  backgroundImage: appProvider.userPhoto.startsWith('http')
                      ? NetworkImage(appProvider.userPhoto)
                      : AssetImage(appProvider.userPhoto) as ImageProvider,
                  radius: 50,
                  child: appProvider.userPhoto.isEmpty
                      ? const Icon(Icons.camera_alt, size: 30)
                      : null,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                appProvider.userName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                appProvider.userEmail,
                style: const TextStyle(
                  color: Color.fromARGB(194, 73, 73, 73),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 30),
              profileCards(
                icon1: Icons.store_outlined,
                title: S.of(context, 'seller_dashboard'),
                icon2: Icons.keyboard_arrow_right_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SellerDashboard(),
                    ),
                  );
                },
              ),
              profileCards(
                icon1: Icons.settings_rounded,
                title: S.of(context, 'settings'),
                icon2: Icons.keyboard_arrow_right_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsPage()),
                  );
                },
              ),
              profileCards(
                icon1: Icons.email,
                title: S.of(context, 'contact'),
                icon2: Icons.keyboard_arrow_right_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ContactUsPage(),
                    ),
                  );
                },
              ),
              profileCards(
                icon1: Icons.share,
                title: S.of(context, 'share_app'),
                icon2: Icons.keyboard_arrow_right_outlined,
              ),
              profileCards(
                icon1: Icons.help,
                title: S.of(context, 'help'),
                icon2: Icons.keyboard_arrow_right_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ContactUsPage(),
                    ),
                  );
                },
              ),
              const Spacer(),
              TextButton(
                onPressed: () async {
                  await appProvider.signOut();
                  if (context.mounted) {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                      (route) => false,
                    );
                  }
                },
                child: Text(
                  S.of(context, 'sign_out'),
                  style: const TextStyle(color: Colors.red, fontSize: 18),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class profileCards extends StatelessWidget {
  const profileCards({
    super.key,
    required this.icon1,
    required this.title,
    required this.icon2,
    this.onTap,
  });
  final IconData icon1;
  final String title;
  final IconData icon2;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: ListTile(
        leading: Icon(icon1),
        title: Text(title),
        trailing: Icon(icon2),
        onTap: onTap,
      ),
    );
  }
}
