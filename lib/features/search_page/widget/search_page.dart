import 'package:ecommerce_app/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/core/data/fake_products.dart';
import 'package:ecommerce_app/core/models/product_model.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String searchText = "";
  TextEditingController searchController = TextEditingController();
  List<Product> filteredProducts = products;

  void searchProduct(String value) {
    setState(() {
      searchText = value;

      filteredProducts = products.where((product) {
        return product.name.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        title: TextField(
          controller: searchController,
          onChanged: searchProduct,
          decoration: InputDecoration(
            hintText: "Search product...",
            prefixIcon: Icon(Icons.search),
            suffixIcon: IconButton(
              onPressed: () {
                searchController.clear();
                setState(() {
                  filteredProducts = products;
                });

                FocusScope.of(context).unfocus();
              },
              icon: Icon(Icons.cancel),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (searchController.text.isNotEmpty)
                  Text(
                    'Results for "${searchController.text}"',
                    style: const TextStyle(
                      color: Color.fromARGB(221, 62, 62, 62),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                Text(
                  "${filteredProducts.length} Results Found",
                  style: const TextStyle(
                    color: Color.fromARGB(255, 115, 96, 237),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Card(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
              
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.network(
                          product.image,
                          width: 150,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(product.name),
                            SizedBox(width: 4),
                            Icon(Icons.add, size: 16),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text("\$${product.price}"),
                      ],
                    ),
                  );
                },
              ),
            ),

            // child: ListView.builder(
            //   itemCount: filteredProducts.length,

            //   itemBuilder: (context, index) {
            //     final product = filteredProducts[index];

            //     return ListTile(
            //       leading: Image.network(
            //         product.image,
            //         width: 60,
            //         fit: BoxFit.cover,
            //       ),

            //       title: Text(product.name),

            //       subtitle: Text(product.brand),

            //       trailing: Text("\$${product.price}"),
            //     );
            //   },
            // ),
          ),
        ],
      ),
    );
  }
}
