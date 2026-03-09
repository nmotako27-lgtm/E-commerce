import 'package:flutter/material.dart';
import 'package:graduation_project/core/utils/colors/colors.dart';

class searchButton extends StatelessWidget {
  const searchButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {},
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
