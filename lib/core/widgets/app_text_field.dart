import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final Image? prefixIcon;

  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool isPassword;
  final int? maxLines;
  String? Function(String?)? validator;
  void Function(String)? onChanged;
  bool isObscure;

  CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.controller,
    this.maxLines,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.isObscure = false,
    this.validator,
    this.onChanged
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode:AutovalidateMode.always ,
      onChanged: widget.onChanged,
      maxLines: widget.isObscure?1:widget.maxLines,
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      obscureText: widget.isObscure,
      validator: widget.validator,
      style: TextStyle(color: AppColors.mainText(context), fontSize: 14),
      decoration: InputDecoration(
        
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  widget.isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: AppColors.secText(context),
                ),
                onPressed: () {
                  setState(() {
                    widget.isObscure = !widget.isObscure;
                  });
                },
              )
            : null,
        hintText: widget.hintText,
        hintStyle: TextStyle(color: AppColors.secText(context), fontSize: 14),
        prefixIcon: widget.prefixIcon!=null?Padding(
          padding: const EdgeInsets.only(left: 16, right: 12),
          child: widget.prefixIcon,
        ):null,
        filled: true,
        fillColor: AppColors.inputs(context),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.stroke(context), width: 1),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.main(context), width: 1.2),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.red),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.red),
        ),
      ),
    );
  }
}