import 'package:blog_post_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){},
           icon: Icon(Icons.settings))
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(12.r),
          child: Column(
            children: [
              SizedBox(
                height: 150,
                width:150,
                child: CircleAvatar(
                  child: Image.asset('assets/icons/user2.png',height: 150,),
                ),
              ),
              Text("User Name", style:  TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.bold
              ),),
              Text("usermail@gmail.com"),
              Text("Users Job Title"),
              SizedBox(height: 16.h,),
              ListTile(
                leading: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.blueGrey.shade800
                  ),
                  child: Icon(Icons.edit)),
                
                title: Text("Edit Profile"),
              ),
              ListTile(
                leading: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.blueGrey.shade800
                  ),
                  child: Icon(Icons.lock_outline)),
                
                title: Text("Update Password"),
              ),
          
              Spacer(),
          
              CustomButton(
                buttonName: "Logout",
                color: Colors.blueGrey.shade800,),
            ],
          ),
        ),
      ),

    );
  }
}