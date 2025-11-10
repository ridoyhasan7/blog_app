import 'package:blog_post_app/core/widgets/custom_button.dart';
import 'package:blog_post_app/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});


  @override
  Widget build(BuildContext context) {

    TextEditingController usernameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController= TextEditingController();


    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up"),
        centerTitle: true,
      ),

      body:  Padding(
        padding: EdgeInsets.all(18.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        
            Text("Username"),
            SizedBox(height: 8.h,),
            CustomTextFormField(
              hintText: "Enter your username",
              controller: usernameController,
              ),
            SizedBox(height: 24.h,),
        
            Text("Email"),
            SizedBox(height: 8.h,),
            CustomTextFormField(
              hintText: "Enter your Email",
              controller: emailController,
              ),
            SizedBox(height: 24.h,),
        
            Text("Password"),
            SizedBox(height: 8.h,),
            CustomTextFormField(
              hintText: "Enter your Password",
              controller: passwordController,
              ),
            SizedBox(height: 24.h,),
        
            Text("Confirm Password"),
            SizedBox(height: 8.h,),
            CustomTextFormField(
              hintText: "Confirm your Password",
              controller: passwordController,
              ),
            SizedBox(height: 24.h,),

            CustomButton(
              buttonName: "Register",
            ),
          ],
        ),
      ),

    );
  }
}