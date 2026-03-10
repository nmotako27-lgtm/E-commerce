import 'package:ecommerce_app/features/filter_page/widget/filter_page.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/core/data/fake_products.dart';
import 'package:ecommerce_app/core/models/product_model.dart';
import 'package:anim_search_bar/anim_search_bar.dart';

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
  void initState() {
    super.initState();

    searchController.addListener(() {
      searchProduct(searchController.text);
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        title: AnimSearchBar(
          width: MediaQuery.of(context).size.width * 0.7,
          textController: searchController,
          rtl: true,
          autoFocus: true,
          color: Color.fromARGB(46, 115, 96, 237),
          textFieldColor: Color.fromARGB(46, 115, 96, 237),
          prefixIcon: Icon(Icons.search, size: 32),
          onSuffixTap: () {
            setState(() {
              searchController.clear();
              filteredProducts = products;
            });

            FocusScope.of(context).unfocus();
          },
          onSubmitted: (value) {
            searchProduct(value);
          },
        ),
        actions: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: const Color.fromARGB(44, 124, 96, 237),
            ),
            child: IconButton(
              icon: Icon(
                Icons.filter_list,
                size: 32,
                color: Color.fromARGB(255, 0, 0, 4),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FilterPage()),
                );
              },
            ),
          ),
        ],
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
            child: GridView.builder(
              itemCount: filteredProducts.length,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];

                return Card(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                        product.image,
                        height: 145,
                        width: 140,
                        fit: BoxFit.cover,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            product.name,
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                          Icon(
                            Icons.add_circle,
                            color: Color.fromARGB(255, 115, 96, 237),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          "\$${product.price}",
                          style: TextStyle(
                            color: Color.fromARGB(255, 115, 96, 237),
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
