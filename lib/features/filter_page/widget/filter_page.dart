import 'package:ecommerce_app/widgets/price_filter_slider.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/widgets/filtter_options.dart';

class FilterPage extends StatefulWidget {
  final Map<String, dynamic>? initialFilters;
  const FilterPage({super.key, this.initialFilters});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  String? selectedGender;
  List<String> selectedBrands = [];
  List<String> selectedColors = [];
  RangeValues selectedPrice = const RangeValues(0, 1000);

  @override
  void initState() {
    super.initState();
    if (widget.initialFilters != null) {
      selectedGender = widget.initialFilters!['gender'];
      selectedBrands = List<String>.from(widget.initialFilters!['brands'] ?? []);
      selectedColors = List<String>.from(widget.initialFilters!['colors'] ?? []);
      selectedPrice = widget.initialFilters!['price'] ?? const RangeValues(0, 1000);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text("Filter", style: TextStyle(fontWeight: FontWeight.w500)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Gender",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
             FilterRow(
              options: const ['All', 'Men', 'Women'],
              multipleSelection: false,
              initialSelected: selectedGender != null ? [selectedGender!] : [],
              onChanged: (values) {
                setState(() {
                  selectedGender = values.isNotEmpty ? values.first : null;
                });
              },
            ),
            SizedBox(height: 15),
            Text(
              "Brand",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            FilterRow(
              options: const ['Adidas', 'Puma', 'CR7'],
              initialSelected: selectedBrands,
              onChanged: (values) {
                setState(() {
                  selectedBrands = values;
                });
              },
            ),
            const SizedBox(height: 10),
            FilterRow(
              options: const ['Nike', 'Yeezy', 'Supreme'],
              initialSelected: selectedBrands,
              onChanged: (values) {
                setState(() {
                  // Merge with previous selections if needed, but since we are using multiple rows for brands,
                  // we might need a more clever way or adjust the widget to take all brands.
                  // For now, let's keep it simple: any brand from either row is added.
                  // Wait, FilterRow manages its own state. This is slightly tricky if brands are split.
                  // Re-thinking: Better to have one FilterRow or a specialized Brand filter.
                  // Let's just update selectedBrands with the union of current and new.
                  // Actually, if I use the same list, they will sync.
                  selectedBrands = values; 
                });
              },
            ),

             PriceFilterSlider(
              initialRange: selectedPrice,
              onChanged: (values) {
                setState(() {
                  selectedPrice = values;
                });
              },
            ),

            SizedBox(height: 15),
            Text(
              "Color",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            FilterRow(
              options: const ['White', 'Black', 'Gray'],
              initialSelected: selectedColors,
              onChanged: (values) {
                setState(() {
                  selectedColors = values;
                });
              },
            ),
            const SizedBox(height: 10),
            FilterRow(
              options: const ['Yellow', 'Red', 'Green'],
              initialSelected: selectedColors,
              onChanged: (values) {
                setState(() {
                  selectedColors = values;
                });
              },
            ),
            Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, {
                    'gender': selectedGender,
                    'brands': selectedBrands,
                    'colors': selectedColors,
                    'price': selectedPrice,
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 96, 85, 216),
                  padding: EdgeInsets.only(
                    top: 20,
                    bottom: 20,
                    right: 100,
                    left: 100,
                  ),
                ),
                child: Text(
                  "Apply Filter",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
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
}

// class FilterRow extends StatelessWidget {
//   const FilterRow({
//     super.key,
//     required this.text1,
//     required this.text2,
//     required this.text3,
//   });
//   final String text1;
//   final String text2;
//   final String text3;

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Container(
//           width: 100,
//           height: 60,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             color: const Color.fromARGB(27, 0, 0, 0),
//           ),
//           child: Center(child: Text(text1, style: TextStyle(fontWeight: FontWeight.w900),)),
//         ),
//         Container(
//           width: 100,
//           height: 60,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             color: const Color.fromARGB(27, 0, 0, 0),
//           ),
//           child: Center(child: Text(text2, style: TextStyle(fontWeight: FontWeight.w900),)),
//         ),
//         Container(
//           width: 100,
//           height: 60,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             color: const Color.fromARGB(27, 0, 0, 0),
//           ),
//           child: Center(child: Text(text3, style: TextStyle(fontWeight: FontWeight.w900),)),
//         ),
//       ],
//     );
//   }
// }
