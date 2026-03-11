import 'package:ecommerce_app/core/providers/app_provider.dart';
import 'package:ecommerce_app/core/utils/localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/features/home_page/home_page.dart';
import 'package:ecommerce_app/features/profile_page/widget/profile_page.dart';
import 'package:ecommerce_app/features/search_page/widget/search_page.dart';
import 'package:ecommerce_app/features/products/products.dart';
import 'package:ecommerce_app/features/cart/cart.dart';
import 'package:ecommerce_app/features/sell_product/sell_product_screen.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  final List<Widget> _pages = [
    const HomePage(),
    const SearchScreen(),
    const Products(),
    const SellProductScreen(),
    const CartPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      body: _pages[appProvider.navIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: appProvider.navIndex,
        selectedFontSize: 18,
        type: BottomNavigationBarType.fixed,
        iconSize: 30,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          appProvider.setNavIndex(index);
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_rounded),
            label: S.of(context, 'home'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.search_rounded),
            label: S.of(context, 'search'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.grid_view_rounded),
            label: S.of(context, 'products'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.add_circle_outline_rounded),
            label: S.of(context, 'sell_product'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.shopping_bag_rounded),
            label: S.of(context, 'cart'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_rounded),
            label: S.of(context, 'profile'),
          ),
        ],
      ),
    );
  }
}
