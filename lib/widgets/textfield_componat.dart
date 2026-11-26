import 'package:flutter/material.dart';

class TextfieldComponat extends StatelessWidget {
  TextEditingController controller;
  String label;
  IconData prefixIcon;
  IconData? sufixIcon;
  bool isObsecure = false;

  TextfieldComponat({
    super.key,
    required this.controller,
    required this.label,
    required this.prefixIcon,
    this.sufixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20,
      shape: BeveledRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(10),
      ),

      child: TextFormField(
        controller: controller,
        obscureText: isObsecure,
        decoration: InputDecoration(
          label: Text(label),
          prefixIcon: Icon(prefixIcon),
          suffixIcon: Icon(sufixIcon),
          border: ShapedInputBorder(shape: Border.all(width: 10)),
        ),

        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please Fill the labels";
          }

          if (label == "Name" && value.length < 3) {
            return "Name must be at least 3 characters";
          } else if (label == "Emial" && value.contains("@gmail.com")) {
            return "Please Enter a valid email";
          } else if (label == "Password" && value.length < 8) {
            return "Password must be greater that 7";
          }
        },
      ),
    );
  }
}
