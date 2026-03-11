import 'package:ecommerce_app/features/filter_page/widget/filter_page.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/core/data/fake_products.dart';
import 'package:ecommerce_app/core/models/product_model.dart';
import 'package:anim_search_bar/anim_search_bar.dart';
import 'package:ecommerce_app/core/providers/app_provider.dart';
import 'package:ecommerce_app/core/services/product_service.dart';
import 'package:ecommerce_app/features/product_details/product_details.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ProductService _productService = ProductService();
  String searchText = "";
  TextEditingController searchController = TextEditingController();
  List<Product> allProducts = [];
  List<Product> filteredProducts = [];
  Map<String, dynamic> activeFilters = {
    'gender': 'All',
    'brands': <String>[],
    'colors': <String>[],
    'price': const RangeValues(0, 1000),
  };

  void searchProduct(String value) {
    setState(() {
      searchText = value;
      _applyAllFilters();
    });
  }

  void _applyAllFilters() {
    filteredProducts = allProducts.where((product) {
      final matchesSearch =
          product.name.toLowerCase().contains(searchText.toLowerCase());
      return matchesSearch && _matchesFilters(product);
    }).toList();
  }

  bool _matchesFilters(Product product) {
    final gender = activeFilters['gender'];
    final brands = activeFilters['brands'] as List<String>;
    final price = activeFilters['price'] as RangeValues;

    if (gender != null && gender != 'All') {
      if (product.gender.toLowerCase() != gender.toLowerCase()) return false;
    }

    if (brands.isNotEmpty) {
      if (!brands.contains(product.brand)) return false;
    }

    if (product.price < price.start || product.price > price.end) return false;

    return true;
  }

  void applyFilters(Map<String, dynamic> filters) {
    setState(() {
      activeFilters = filters;
      _applyAllFilters();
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
        leading: null,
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
              onPressed: () async {
                final result = await Navigator.push<Map<String, dynamic>>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FilterPage(initialFilters: activeFilters),
                  ),
                );
                if (result != null) {
                  applyFilters(result);
                }
              },
            ),
          ),
        ],
      ),
      body: StreamBuilder<List<Product>>(
        stream: _productService.getProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          allProducts = snapshot.data ?? [];
          _applyAllFilters();

          return Column(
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
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetails(
                              name: product.name,
                              price: "\$${product.price}",
                              image: product.image,
                              description:
                                  'High quality ${product.name} from ${product.brand}.',
                            ),
                          ),
                        );
                      },
                      child: Card(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            product.image.startsWith('http')
                                ? Image.network(
                                    product.image,
                                    height: 145,
                                    width: 140,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(Icons.broken_image,
                                                size: 145),
                                  )
                                : Image.asset(
                                    product.image,
                                    height: 145,
                                    width: 140,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(Icons.broken_image,
                                                size: 145),
                                  ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      product.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Provider.of<AppProvider>(
                                      context,
                                      listen: false,
                                    ).addToCart(product);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "${product.name} added to cart",
                                        ),
                                        duration: const Duration(seconds: 1),
                                        backgroundColor: const Color(0xFF6055D8),
                                      ),
                                    );
                                  },
                                  child: const Icon(
                                    Icons.add_circle,
                                    color: Color(0xFF6055D8),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Text(
                                "\$${product.price}",
                                style: const TextStyle(
                                  color: Color(0xFF6055D8),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
