import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final ValueChanged? onChanged;
  final TextEditingController? controller;
  final String? hintText;
  final TextInputType textInputType;
  final FormFieldValidator<String>? validator;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.textInputType = TextInputType.text,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: textInputType,
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        hintStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Colors.grey,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(
            style: BorderStyle.solid,
            width: 1,
            color: Colors.grey,
          ),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: Colors.red),
        ),
        border: const OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: Color(0xff092C4C)),
          borderRadius: BorderRadius.all(Radius.circular(5.0)),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
      ),
      style: const TextStyle(color: Colors.black),
      validator: validator,
    );
  }
}

class AppPassword extends StatefulWidget {
  final ValueChanged? onChanged;
  final TextEditingController? controller;
  final String? hintText;
  final bool isPasswordObscure;
  final TextInputType textInputType;
  final FormFieldValidator<String>? validator;
  final Function? onTap;

  const AppPassword({
    super.key,
    required this.controller,
    required this.hintText,
    this.textInputType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.isPasswordObscure = false,
    this.onTap,
  });

  @override
  State<AppPassword> createState() => _AppPasswordState();
}

class _AppPasswordState extends State<AppPassword> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      decoration: InputDecoration(
        isDense: true,
        hintText: widget.hintText,
        hintStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Colors.grey,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(
            style: BorderStyle.solid,
            width: 1.0,
            color: Colors.grey,
          ),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: 1.0, color: Colors.red),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1,
            color: Theme.of(context).dividerColor,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(5.0)),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              _isObscured = !_isObscured;
            });
          },
          icon: widget.isPasswordObscure
              ? const SizedBox(width: 2)
              : _isObscured
                  ? const Icon(Icons.visibility_off_outlined)
                  : const Icon(Icons.visibility),
        ),
      ),
      onChanged: widget.onChanged,
      obscureText: _isObscured,
      validator: widget.validator,
    );
  }
}
