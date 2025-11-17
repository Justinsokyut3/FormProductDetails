import 'package:flutter/material.dart';

class CategoryRadioGroup extends StatefulWidget {
  final Function(String) onChanged;

  const CategoryRadioGroup({required this.onChanged});

  @override
  State<CategoryRadioGroup> createState() => _CategoryRadioGroupState();
}

class _CategoryRadioGroupState extends State<CategoryRadioGroup> {
  String _selectedCategory = 'Electronics';

  @override
  Widget build(BuildContext context) {
    final categories = ['Electronics', 'Furniture', 'Clothing'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Category', style: TextStyle(fontWeight: FontWeight.bold)),
        ...categories.map((category) {
          return RadioListTile<String>(
            title: Text(category),
            value: category,
            groupValue: _selectedCategory,
            onChanged: (value) {
              setState(() {
                _selectedCategory = value!;
              });
              widget.onChanged(value!);
            },
          );
        }),
      ],
    );
  }
}