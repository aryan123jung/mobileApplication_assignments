import 'package:flutter/material.dart';

class MyRadioButton extends StatelessWidget {
  const MyRadioButton({super.key, required this.value, required this.groupValue, required this.onChanged, required this.label});


  final String value;
  final String groupValue;
  final Function(String?) onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    return RadioListTile(
      value: value, 
      groupValue: groupValue, 
      onChanged: onChanged,
      title: Text(label),
    );
  }
}