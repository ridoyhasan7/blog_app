import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {

  final String buttonName ;
   Color? color ;
   CustomButton({
    super.key, required this.buttonName,  this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r)
          ),
          backgroundColor: color ??  Color(0xffE36527) 
        ),
        onPressed: (){},
       child: Text(buttonName , style: TextStyle(color: Colors.white),)),
    );
  }
}