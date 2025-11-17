import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/category_radio.dart';
import '../widgets/result_dialog.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final serialController = TextEditingController();
  final priceController = TextEditingController();

  String _selectedCategory = 'Electronics';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final product = ProductData.fromControllers(
        nameController: nameController,
        serialController: serialController,
        priceController: priceController,
        category: _selectedCategory,
      );

      showResultDialog(
        context,
        'Product Registered!',
        'Name: ${product.name}\n'
            'Serial: ${product.serial}\n'
            'Price: \$${product.price.toStringAsFixed(2)}\n'
            'Category: ${product.category}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Registration Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                label: 'Product Name',
                icon: Icons.shopping_bag,
                controller: nameController,
                validator: (value) =>
                value!.isEmpty ? 'Enter product name' : null,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                label: 'Serial Number',
                icon: Icons.confirmation_num,
                controller: serialController,
                validator: (value) =>
                value!.isEmpty ? 'Enter serial number' : null,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                label: 'Price',
                icon: Icons.attach_money,
                controller: priceController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter product price';
                  }
                  final price = double.tryParse(value);
                  if (price == null || price <= 0) {
                    return 'Enter a positive number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              CategoryRadioGroup(onChanged: (value) {
                _selectedCategory = value;
              }),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}