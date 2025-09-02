
import 'package:cinefyy/res/Color/app_colors.dart';
import 'package:flutter/material.dart';

class MyTextformField extends StatelessWidget {
  final String hintText;
  final TextEditingController Controller;
  final FocusNode? focusNode;
  final IconData? PreIcon; // Changed from FontAwesomeIconData to IconData
  final bool obscure;
  final Function(String)? onSubmission;
  final Key? fieldKey;
  final FormFieldValidator<String> ?validator;
  final bool isSignup;

  const MyTextformField({super.key,
    required this.PreIcon,
    required this.hintText,
    required this.Controller,
    this.obscure = false,
    this.fieldKey,
    this.onSubmission,
    this.validator,
    this.focusNode,
    this.isSignup=false
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 3, bottom: 3, right: 10),
      child: TextFormField(
        controller: Controller,
        obscureText: obscure,
        focusNode: focusNode,
        key: fieldKey,
        validator: validator,
        onFieldSubmitted: onSubmission,
        decoration: InputDecoration(
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: isSignup?Colors.white :AppColors.ButtonColor, width: 2), // your color
          ),
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xffcccccc),
            fontFamily: "Poppins",
          ),
          prefixIcon: PreIcon != null ? Icon(PreIcon) : null,
          prefixIconColor:  Color(0xff3A3A3A),
        ),

        style:  TextStyle(
          color: isSignup ?Colors.white :Color(0xff3A3A3A),
          fontFamily: "Poppins",
        ),

      ),
    );
  }
}
