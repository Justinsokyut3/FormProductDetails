import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  String gender = 'Male';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final user = UserData.fromControllers(
        nameController: nameController,
        emailController: emailController,
        phoneController: phoneController,
        gender: gender,
      );

      showResultDialog(
        context,
        'User Registered!',
        'Name: ${user.name}\n'
            'Email: ${user.email}\n'
            'Phone: ${user.phone}\n'
            'Gender: ${user.gender}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Registration Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                label: 'Full Name',
                icon: Icons.person,
                controller: nameController,
                validator: (value) =>
                value!.isEmpty ? 'Enter your name' : null,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                label: 'Email',
                icon: Icons.email,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                value!.isEmpty ? 'Enter your email' : null,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                label: 'Phone Number',
                icon: Icons.phone,
                controller: phoneController,
                keyboardType: TextInputType.phone,
                validator: (value) =>
                value!.isEmpty ? 'Enter your phone number' : null,
              ),
              const SizedBox(height: 20),
              const Text('Gender', style: TextStyle(fontWeight: FontWeight.bold)),
              RadioListTile(
                title: const Text('Male'),
                value: 'Male',
                groupValue: gender,
                onChanged: (v) => setState(() => gender = v!),
              ),
              RadioListTile(
                title: const Text('Female'),
                value: 'Female',
                groupValue: gender,
                onChanged: (v) => setState(() => gender = v!),
              ),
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