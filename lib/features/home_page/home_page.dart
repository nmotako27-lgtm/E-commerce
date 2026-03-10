import 'package:flutter/material.dart';
import 'package:graduation_project/features/home_page/widgets/custom_appbar.dart';
import 'package:graduation_project/features/home_page/widgets/featured_list.dart';
import 'package:graduation_project/features/home_page/widgets/popular_list.dart';
import 'package:graduation_project/features/home_page/widgets/scroll_banner.dart';
import 'package:graduation_project/features/home_page/widgets/search_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(top: 16.0, left: 8, right: 8),
        child: ListView(
          children: [
            CustomAppBar(),
            SizedBox(height: 16),
            SearchButton(),
            SizedBox(height: 16),
            PromoBanner(),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                    ),
                  ),
                  TextButton(onPressed: () {}, child: Text('See All')),
                ],
              ),
            ),
            FeaturedList(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Most Popular',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                    ),
                  ),
                  TextButton(onPressed: () {}, child: Text('See All')),
                ],
              ),
            ),
            PopularList(),
          ],
        ),
      ),
    );
  }
}
