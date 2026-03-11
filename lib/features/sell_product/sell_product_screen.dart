import 'dart:io';
import 'package:ecommerce_app/core/models/product_model.dart';
import 'package:ecommerce_app/core/services/product_service.dart';
import 'package:ecommerce_app/core/services/supabase_service.dart';
import 'package:ecommerce_app/core/providers/app_provider.dart';
import 'package:ecommerce_app/core/utils/localization.dart';
import 'package:flutter/foundation.dart'; // For kIsWeb
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class SellProductScreen extends StatefulWidget {
  const SellProductScreen({super.key});

  @override
  State<SellProductScreen> createState() => _SellProductScreenState();
}

class _SellProductScreenState extends State<SellProductScreen> {
  final ProductService _productService = ProductService();
  final SupabaseService _supabaseService = SupabaseService();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _selectedCategory;
  final List<String> _categories = [
    'Shoes',
    'Clothing',
    'Accessories',
    'Electronics',
  ];

  final List<XFile?> _selectedImages = [null, null, null];
  bool _isUploading = false;

  Future<void> _pickImage(int index) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImages[index] = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          S.of(context, 'sell_product'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add Product Photos',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildAddImageButton(0),
                const SizedBox(width: 12),
                _buildAddImageButton(1),
                const SizedBox(width: 12),
                _buildAddImageButton(2),
              ],
            ),
            const SizedBox(height: 32),
            _buildTextField(
              _nameController,
              'Product Name',
              Icons.shopping_bag_outlined,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              _priceController,
              'Price (\$)',
              Icons.attach_money,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            _buildDropdown(),
            const SizedBox(height: 16),
            _buildTextField(
              _descriptionController,
              'Description',
              Icons.description_outlined,
              maxLines: 4,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isUploading
                    ? null
                    : () async {
                        if (_nameController.text.isEmpty ||
                            _priceController.text.isEmpty ||
                            _selectedCategory == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please fill all required fields'),
                            ),
                          );
                          return;
                        }

                        setState(() => _isUploading = true);

                        try {
                          String imageUrl =
                              'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=2070&auto=format&fit=crop'; // Default

                          // Upload the first available image
                          final firstImageIdx = _selectedImages.indexWhere((img) => img != null);
                          if (firstImageIdx != -1) {
                            final firstImage = _selectedImages[firstImageIdx]!;
                            String? uploadedUrl;
                            if (kIsWeb) {
                              final bytes = await firstImage.readAsBytes();
                              uploadedUrl = await _supabaseService.uploadImageBytes(
                                bytes,
                                firstImage.name,
                              );
                            } else {
                              uploadedUrl = await _supabaseService.uploadImage(File(firstImage.path));
                            }

                            if (uploadedUrl != null) {
                              imageUrl = uploadedUrl;
                            }
                          }

                          final newProduct = Product(
                            name: _nameController.text,
                            brand:
                                _selectedCategory!, // Using category as brand for now
                            price:
                                double.tryParse(_priceController.text) ?? 0.0,
                            image: imageUrl,
                            gender: 'Unisex',
                          );

                          await _productService.addProduct(newProduct);
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Product posted successfully!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                            // Clear inputs
                            _nameController.clear();
                            _priceController.clear();
                            _descriptionController.clear();
                            setState(() {
                              _selectedCategory = null;
                              for (int i = 0; i < _selectedImages.length; i++) {
                                _selectedImages[i] = null;
                              }
                            });
                            // Switch to Home Tab
                            appProvider.setNavIndex(0);
                          }
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error posting product: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } finally {
                          if (mounted) {
                            setState(() => _isUploading = false);
                          }
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6055D8),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  _isUploading ? '...' : S.of(context, 'post_item'),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddImageButton(int index) {
    final image = _selectedImages[index];
    return GestureDetector(
      onTap: () => _pickImage(index),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: const Color(0xFFF8F7F7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD9D9D9)),
          image: image != null
            ? DecorationImage(
                image: kIsWeb
                    ? NetworkImage(image.path)
                    : FileImage(File(image.path)) as ImageProvider,
                fit: BoxFit.cover,
              )
            : null,
        ),
        child: image == null
            ? const Icon(Icons.add_a_photo_outlined, color: Color(0xFF9E9E9E))
            : null,
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF9E9E9E)),
        filled: true,
        fillColor: const Color(0xFFF8F7F7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF6055D8), width: 1.5),
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F7F7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD9D9D9)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory,
          hint: const Text('Select Category'),
          isExpanded: true,
          items: _categories.map((String category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(category),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedCategory = value);
          },
        ),
      ),
    );
  }
}
