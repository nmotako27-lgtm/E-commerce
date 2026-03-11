import 'package:ecommerce_app/core/utils/localization.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/features/home_page/widgets/custom_appbar.dart';
import 'package:ecommerce_app/features/home_page/widgets/featured_list.dart';
import 'package:ecommerce_app/features/home_page/widgets/popular_list.dart';
import 'package:ecommerce_app/features/home_page/widgets/scroll_banner.dart';
import 'package:ecommerce_app/features/home_page/widgets/search_button.dart';
import 'package:ecommerce_app/features/products/products.dart';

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
                    S.of(context, 'featured'),
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Products(),
                        ),
                      );
                    },
                    child: const Text('See All'),
                  ),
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
                    S.of(context, 'most_popular'),
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Products(),
                        ),
                      );
                    },
                    child: Text(S.of(context, 'see_all')),
                  ),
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
