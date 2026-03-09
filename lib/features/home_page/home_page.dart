import 'package:flutter/material.dart';
import 'package:graduation_project/features/home_page/widgets/customAppBar.dart';
import 'package:graduation_project/features/home_page/widgets/scrollBanner.dart';
import 'package:graduation_project/features/home_page/widgets/searchButton.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 16.0, left: 8, right: 8),
          child: Column(
            children: [
              customAppBar(),
              SizedBox(height: 16),
              searchButton(),
              SizedBox(height: 16),
              PromoBanner(),
            ],
          ),
        ),
      ),
    );
  }
}
