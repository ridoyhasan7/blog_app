import 'package:blog_post_app/core/widgets/custom_button.dart';
import 'package:blog_post_app/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpdateProfileScreen extends StatelessWidget {
  const UpdateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Profile"),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(12.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    SizedBox(
                      height: 150,
                      width:150,
                      child: CircleAvatar(
                        child: Image.asset('assets/icons/user2.png',height: 150,),
                      ),
                    ),
                    Text(
                      textAlign: TextAlign.start,
                      "User Name", style:  TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold
                    ),),
                    Text("@user"),

                    SizedBox(height: 32.h,),
                
                  ]),
              ),
                
                  Text(
                    textAlign: TextAlign.start,
                    "Display Name"),
                  CustomTextFormField(hintText: "User Name"),
                  SizedBox(height: 32.h,),
                
                  
                  Text("Email"),
                  CustomTextFormField(hintText: "user current email"),
                  SizedBox(height: 32.h,),
                
                
                  Text("Bio"),
                  TextFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade800,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 30
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none
                      )
                    ),
                  ),

                  Spacer(),
                  CustomButton(buttonName: "Update Profile")
                
            ],
          ),
        ),
      ),

    );
  }
}