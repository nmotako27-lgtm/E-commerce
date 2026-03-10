import 'package:flutter/material.dart';
import 'package:graduation_project/core/utils/colors/colors.dart';
import 'package:graduation_project/core/utils/images/images.dart';

class PopularList extends StatefulWidget {
  const PopularList({super.key});

  @override
  State<PopularList> createState() => _PopularListState();
}

class _PopularListState extends State<PopularList> {
  final List<Map<String, String>> products = [
    {'name': 'LG TV', 'price': '\$330', 'image': Images.tv},
    {'name': 'Hoodie', 'price': '\$50', 'image': Images.hoodie},
    {'name': 'Jacket', 'price': '\$400', 'image': Images.jacket},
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
