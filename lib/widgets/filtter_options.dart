import 'package:flutter/material.dart';

class FilterRow extends StatefulWidget {
  const FilterRow({
    super.key,
    required this.options,
    this.multipleSelection = true,
    this.onChanged,
    this.initialSelected = const [],
  });

  final List<String> options; 
  final bool multipleSelection;
  final ValueChanged<List<String>>? onChanged;
  final List<String> initialSelected;

  @override
  State<FilterRow> createState() => _FilterRowState();
}

class _FilterRowState extends State<FilterRow> {
  late List<bool> isSelected;

  @override
  void initState() {
    super.initState();
    isSelected = widget.options
        .map((option) => widget.initialSelected.contains(option))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.options.length, (index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              if (!widget.multipleSelection) {
                isSelected = List.filled(widget.options.length, false);
              }
              isSelected[index] = !isSelected[index]; 
              if (widget.onChanged != null) {
                List<String> selectedOptions = [];
                for (int i = 0; i < isSelected.length; i++) {
                  if (isSelected[i]) {
                    selectedOptions.add(widget.options[i]);
                  }
                }
                widget.onChanged!(selectedOptions);
              }
            });
          },
          child: Container(
            width: 100,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: isSelected[index]
                  ? const Color.fromARGB(255, 96, 85, 216)
                  : const Color.fromARGB(27, 0, 0, 0),
            ),
            child: Center(
              child: Text(
                widget.options[index],
                style: TextStyle(
                  fontWeight: isSelected[index] ? FontWeight.bold : FontWeight.w900,
                  color: isSelected[index] ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
