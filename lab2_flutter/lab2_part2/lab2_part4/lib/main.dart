import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ================= MAIN =================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: RegisterPage(),
    );
  }
}

// ================= REGISTER PAGE =================
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Application"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Image.asset('asset/images/3d_avatar_21.jpg'),

            CustomTextField(
              label: 'First Name',
              controller: firstNameController,
            ),

            CustomTextField(
              label: 'Last Name',
              controller: lastNameController,
            ),

            const CustomTextField(
              label: 'Email',
              sufixText: '@mlrtm.ac.in',
            ),

            const CustomTextField(
              prefixText: '+91',
              label: 'Phone Number',
              keyboardType: TextInputType.phone,
              maxLength: 10,
            ),

            const Divider(indent: 8, endIndent: 8),

            const CustomTextField(label: 'Username'),
            const CustomTextField(label: 'Password', obscureText: true),
            const CustomTextField(label: 'Confirm Password', obscureText: true),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                String fullName =
                    "${firstNameController.text} ${lastNameController.text}";

                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Registration Successful"),
                    content: Text("Welcome, $fullName"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Register"),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= CUSTOM TEXT FIELD =================
class CustomTextField extends StatelessWidget {
  final String label;
  final String? prefixText;
  final String? sufixText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int? maxLength;
  final TextEditingController? controller;

  const CustomTextField({
    super.key,
    required this.label,
    this.prefixText,
    this.sufixText,
    this.obscureText = false,
    this.keyboardType,
    this.maxLength,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        maxLength: maxLength,
        decoration: InputDecoration(
          labelText: label,
          prefixText: prefixText,
          suffixText: sufixText,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}