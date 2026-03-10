import 'package:flutter/material.dart';
import 'package:graduation_project/core/utils/colors/colors.dart';
import 'package:graduation_project/core/utils/images/images.dart';

class FeaturedList extends StatefulWidget {
  const FeaturedList({super.key});

  @override
  State<FeaturedList> createState() => _FeaturedListState();
}

class _FeaturedListState extends State<FeaturedList> {
  final List<Map<String, String>> products = [
    {'name': 'Watch', 'price': '\$40', 'image': Images.watch},
    {'name': 'Nike Shoes', 'price': '\$430', 'image': Images.nike},
    {'name': 'Airpods', 'price': '\$333', 'image': Images.airpods},
  ];

  late List<bool> isFavorited;

  @override
  void initState() {
    super.initState();
    isFavorited = List.filled(products.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        separatorBuilder: (context, index) => SizedBox(width: 8),
        itemBuilder: (context, index) => SizedBox(
          width: 150,
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          products[index]['image']!,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            iconSize: 20,
                            padding: EdgeInsets.all(4),
                            constraints: BoxConstraints(),
                            icon: Icon(
                              isFavorited[index]
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: AppColors.heartFrame,
                            ),
                            onPressed: () {
                              setState(() {
                                isFavorited[index] = !isFavorited[index];
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        products[index]['name']!,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        products[index]['price']!,
                        style: TextStyle(color: AppColors.priceColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
