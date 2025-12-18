import 'package:flutter/material.dart';
import '../app_sizes/app_sizes.dart';
import '../theme/app_colors.dart';

typedef Validator = String? Function(String? text)?;

class CustomTextFormField extends StatefulWidget {
  CustomTextFormField({
    super.key,
    required this.title,
    required this.controller,
    required this.hintText,
    this.validator,
    this.obscureText = false,
    this.keyboardType=TextInputType.text
  });

  final String title;
  final TextEditingController controller;
  final String hintText;
  final Validator validator;
  final bool obscureText;
  final TextInputType keyboardType;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isVisibility = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.headlineSmall),
        SizedBox(height: AppSizes.h15),
        TextFormField(
          keyboardType:widget.keyboardType,
          obscureText: widget.obscureText && isVisibility,
          controller: widget.controller,
          decoration: InputDecoration(
            suffixIcon:widget.obscureText? IconButton(
              onPressed: () {
                if (isVisibility) {
                  isVisibility = false;
                } else {
                  isVisibility = true;
                }
                setState(() {});
              },
              icon: Icon(!isVisibility ? Icons.visibility : Icons.visibility_off_outlined),
            ):null,
            hintStyle: TextStyle(color: Color(0xFFDADADA)),
            hintText: widget.hintText,
          ),
          cursorColor: AppColors.blackColorLight,

          validator: widget.validator,
        ),
      ],
    );
  }
}
