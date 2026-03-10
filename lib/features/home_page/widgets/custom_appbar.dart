import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CircleAvatar(radius: 20, backgroundColor: Colors.black),
        Column(
          children: [
            Text('Hello!'),
            Text('User', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        SizedBox(width: 160),
        Icon(Icons.notifications_on_sharp),
      ],
    );
  }
}
