import 'package:blog_post_app/core/widgets/custom_button.dart';
import 'package:blog_post_app/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign in"),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(18.r),
        child: Column(
          children: [
            Text("Welcome Back!",style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold
            ),),
            
            SizedBox(height: 24.h,),

            CustomTextFormField(
              hintText: "username",
            ),
            SizedBox(height: 24.h,),
            CustomTextFormField(
              hintText: "password",
            ),

            SizedBox(height: 24.h,),

            CustomButton(
              buttonName: "Sign in",
            ),

            Spacer(),

             Text("Don't have an account? "),
            SizedBox(height: 12.h,),

            TextButton(
              onPressed: () {
                
              },
             child: Text("Sign Up", style: TextStyle(color: Colors.white),)),

          ],
        ),
      ),
    );
  }
}

