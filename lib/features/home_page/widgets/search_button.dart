import 'package:ecommerce_app/core/utils/localization.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/core/utils/colors/colors.dart';

class SearchButton extends StatelessWidget {
  const SearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        // Navigator.of(context).push(searchpage),
      },
      child: Container(
        padding: const EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          color: AppColors.searchBarColor,
          borderRadius: BorderRadius.circular(20),
        ),
        height: 50,
        child: Row(
          children: [
            const Icon(Icons.search),
            const SizedBox(width: 10),
            Text(S.of(context, 'search')),
          ],
        ),
      ),
    );
  }
}
