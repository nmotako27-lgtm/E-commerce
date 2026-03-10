import 'package:flutter/material.dart';
import 'package:graduation_project/core/utils/colors/colors.dart';

class SearchButton extends StatelessWidget {
  const SearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        // Navigator.of(context).push(searchpage),
      },
      child: Container(
        padding: EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          color: AppColors.searchBarColor,
          borderRadius: BorderRadius.circular(20),
        ),
        height: 50,
        child: Row(
          children: [
            Icon(Icons.search),
            SizedBox(width: 10),
            Text('Search here'),
          ],
        ),
      ),
    );
  }
}
