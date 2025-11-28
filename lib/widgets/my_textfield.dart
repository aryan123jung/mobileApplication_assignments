import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  const MyTextfield({super.key, required this.controller, required this.text, required this.errorText, this.keyboardType});


  final TextEditingController controller;
  final String text;
  final String errorText;
  final TextInputType? keyboardType;
  @override
  Widget build(BuildContext context) {
    return TextFormField(decoration: InputDecoration(labelText: text,hintText: "e.g.123",border: OutlineInputBorder()),
    controller: controller,
    keyboardType: keyboardType,
    validator: (value) {
      if (value!.isEmpty){
        return errorText;
      }
      return null;
    },
    );
  }
}