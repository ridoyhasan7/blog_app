import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextFormField extends StatelessWidget {

  final String hintText;
  final TextEditingController? controller ;

  const CustomTextFormField({
    super.key, required this.hintText, this.controller 
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            filled: true,
            fillColor: Color(0xff292E38),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none
            )
          ),
    );
  }
}