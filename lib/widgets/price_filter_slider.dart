import 'package:flutter/material.dart';

class PriceFilterSlider extends StatefulWidget {
  const PriceFilterSlider({
    super.key,
    this.min = 0,
    this.max = 1000,
    this.onChanged,
    this.initialRange,
  });

  final double min;
  final double max;
  final ValueChanged<RangeValues>? onChanged;
  final RangeValues? initialRange;

  @override
  State<PriceFilterSlider> createState() => _PriceFilterSliderState();
}

class _PriceFilterSliderState extends State<PriceFilterSlider> {
  late RangeValues selectedRange;

  @override
  void initState() {
    super.initState();
    selectedRange = widget.initialRange ?? RangeValues(widget.min, widget.max);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 15),
            Text(
              "Price Range",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "\$${selectedRange.start.toInt()}",
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
            ),
            Text(
              "\$${selectedRange.end.toInt()}",
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
            ),
          ],
        ),
        RangeSlider(
          values: selectedRange,
          min: widget.min,
          max: widget.max,
          divisions: 20,
          labels: RangeLabels(
            "\$${selectedRange.start.toInt()}",
            "\$${selectedRange.end.toInt()}",
          ),
          onChanged: (values) {
            setState(() {
              selectedRange = values;
            });
            if (widget.onChanged != null) {
              widget.onChanged!(values);
            }
          },
        ),
      ],
    );
  }
}
