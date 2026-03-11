import 'package:flutter/material.dart';

class S {
  static String of(BuildContext context, String key) {
    final locale = Localizations.localeOf(context).languageCode;
    return _strings[locale]?[key] ?? _strings['en']?[key] ?? key;
  }

  static const Map<String, Map<String, String>> _strings = {
    'en': {
      'app_title': 'E-Commerce App',
      'search': 'Search',
      'home': 'Home',
      'cart': 'Cart',
      'profile': 'Profile',
      'settings': 'Settings',
      'language': 'Language',
      'sign_out': 'Sign Out',
      'seller_dashboard': 'Seller Dashboard',
      'contact': 'Contact',
      'share_app': 'Share App',
      'help': 'Help',
      'add_to_cart': 'Added to cart',
      'results_found': 'Results Found',
      'sell_product': 'Sell Product',
      'post_item': 'Post Item',
      'product_name': 'Product Name',
      'price': 'Price',
      'category': 'Category',
      'description': 'Description',
      'featured': 'Featured',
      'most_popular': 'Most Popular',
      'see_all': 'See All',
    },
    'ar': {
      'app_title': 'متجر إلكتروني',
      'search': 'بحث',
      'home': 'الرئيسية',
      'cart': 'السلة',
      'profile': 'الملف الشخصي',
      'settings': 'الإعدادات',
      'language': 'اللغة',
      'sign_out': 'تسجيل الخروج',
      'seller_dashboard': 'لوحة البائع',
      'contact': 'اتصل بنا',
      'share_app': 'مشاركة التطبيق',
      'help': 'المساعدة',
      'add_to_cart': 'تم الإضافة للسلة',
      'results_found': 'نتائج تم العثور عليها',
      'sell_product': 'بيع منتج',
      'post_item': 'نشر المنتج',
      'product_name': 'اسم المنتج',
      'price': 'السعر',
      'category': 'الفئة',
      'description': 'الوصف',
      'featured': 'المميزات',
      'most_popular': 'الأكثر شهرة',
      'see_all': 'عرض الكل',
    },
  };
}
