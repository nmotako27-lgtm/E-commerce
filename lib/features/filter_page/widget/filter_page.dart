import 'package:ecommerce_app/widgets/price_filter_slider.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/widgets/filtter_options.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  String? selectedGender;
  List<String> selectedBrands = [];
  List<String> selectedColors = [];
  RangeValues selectedPrice = RangeValues(0, 1000);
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
            FilterRow(options: ['All', 'Men', 'Women'],),
            SizedBox(height: 15),
            Text(
              "Brand",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
             FilterRow(options: ['Adidas', 'Puma', 'CR7'],),
            SizedBox(height: 10),
            FilterRow(options: ['Nike', 'Yeezy', 'Supreme'],),

            PriceFilterSlider(),

            SizedBox(height: 15),
            Text(
              "Color",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            FilterRow(options: ['White', 'Black', 'Gray'],),
            SizedBox(height: 10),
            FilterRow(options: ['Yellow', 'Red', 'Green'],),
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
                  backgroundColor: .fromARGB(255, 96, 85, 216),
                  padding:EdgeInsets.only(top: 20, bottom: 20, right: 100, left: 100)
                ),
                child: Text(
                  "Apply Filter",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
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
