import 'package:flutter/material.dart';
import 'package:graduation_project/core/utils/colors/colors.dart';
import 'package:graduation_project/core/utils/images/images.dart';
import 'package:graduation_project/features/product_details/product_details.dart';

class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  final List<Map<String, String>> products = [
    {'name': 'Watch', 'price': '\$40', 'image': Images.watch},
    {'name': 'Nike Shoes', 'price': '\$430', 'image': Images.nike},
    {'name': 'LG TV', 'price': '\$330', 'image': Images.tv},
    {'name': 'Airpods', 'price': '\$333', 'image': Images.airpods},
    {'name': 'Jacket', 'price': '\$50', 'image': Images.jacket},
    {'name': 'Hoodie', 'price': '\$400', 'image': Images.hoodie},
  ];

  late List<bool> isFavorited;

  @override
  void initState() {
    super.initState();
    isFavorited = List.filled(products.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text(
          'Products',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          products[index]['image']!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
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
                SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          products[index]['name']!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          products[index]['price']!,
                          style: TextStyle(color: Colors.indigo, fontSize: 13),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        iconSize: 18,
                        padding: EdgeInsets.all(4),
                        constraints: BoxConstraints(),
                        icon: Icon(Icons.add, color: Colors.white),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetails(
                                name: products[index]['name']!,
                                price: products[index]['price']!,
                                image: products[index]['image']!,
                                description: 'Your description here',
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
