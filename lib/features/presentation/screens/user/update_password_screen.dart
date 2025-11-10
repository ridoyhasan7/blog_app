import 'dart:ffi';

import 'package:blog_post_app/core/widgets/custom_button.dart';
import 'package:blog_post_app/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpdatePasswordScreen extends StatelessWidget {
  const UpdatePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Password"),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 32.h,),


              Text("Current Password"),
                SizedBox(height: 8.h,),
                CustomTextFormField(
                  hintText: "Enter your Current Password",
                  
                  ),
                SizedBox(height: 24.h,),
            
                Text("New Password"),
                SizedBox(height: 8.h,),
                CustomTextFormField(
                  hintText: "Enter your new Password",
                  ),
                SizedBox(height: 24.h,),
          
                Text("Confirm New Password"),
                SizedBox(height: 8.h,),
                CustomTextFormField(
                  hintText: "Confirm your new Password",
                  ),
                SizedBox(height: 24.h,),

                Spacer(),
          
                CustomButton(
                  buttonName: "Update Password",
                ),
            ],
          ),
        ),
      ),

    );
  }
}