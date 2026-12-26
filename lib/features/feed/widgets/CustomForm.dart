import 'package:flutter/material.dart';

class Customform extends StatelessWidget{
  final String label;
  final String? validationMessage;
  final TextEditingController controller;
  final TextInputType textInputType;
  final String? Function(String?)? customValidator;


  const Customform({
    super.key,
    required this.label,
    required this.controller,
    this.validationMessage,
    required this.textInputType,
    this.customValidator,
  });
  @override
  Widget build(BuildContext context){
    return
        TextFormField(
          controller: controller,
          validator:customValidator ??
                  (value) {
                if (validationMessage != null && (value == null || value.trim().isEmpty)) {
                  return validationMessage;
                }
                return null;
              },
          keyboardType: textInputType,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            hintText: label,
            filled: true,
            fillColor: Colors.grey.shade100,
          ),
        );
  }
}


