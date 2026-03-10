import 'package:ecommerce_app/features/profile_page/widget/profile_page.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings", style: TextStyle(fontWeight: FontWeight.w500)),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 15.0, right: 20, left: 20),
            child: Text(
              "Account",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                "https://www.shutterstock.com/image-photo/beauty-charisma-head-shot-portrait-600nw-2647728057.jpg",
              ),
              radius: 25,
            ),
            title: Text('Youstina Sameh'),
            subtitle: Text('youstinasameh24@gmail.com'),
            trailing: Icon(Icons.keyboard_arrow_right_outlined),
          ),
          Center(child: Container(width: 300, height: 1, color: Colors.black)),
          Padding(
            padding: const EdgeInsets.only(top: 15.0, right: 20, left: 20),
            child: Text(
              "Setting",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(height: 30),
          profileCards(
            icon1: Icons.notifications,
            title: 'Notification',
            icon2: Icons.keyboard_arrow_right_outlined,
            onTap: () {},
          ),
          profileCards(
            icon1: Icons.language,
            title: "Language",
            icon2: Icons.keyboard_arrow_right_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsPage()),
              );
            },
          ),
          profileCards(
            icon1: Icons.privacy_tip,
            title: "Privacy",
            icon2: Icons.keyboard_arrow_right_outlined,
          ),
          profileCards(
            icon1: Icons.headset_mic,
            title: "Help Center",
            icon2: Icons.keyboard_arrow_right_outlined,
          ),
          profileCards(
            icon1: Icons.info_sharp,
            title: "About us",
            icon2: Icons.keyboard_arrow_right_outlined,
          ),
        ],
      ),
    );
  }
}
