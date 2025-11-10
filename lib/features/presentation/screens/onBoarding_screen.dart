import 'package:blog_post_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 320.h,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/onBoarding.png"),
                  fit: BoxFit.cover
                  )
              ),
            ),
        
            SizedBox(height: 20.h),
        
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 12.r),
              child: Text(
                textAlign: TextAlign.center,
                "Welcome to Your Personal Blog Space", style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
              ),
              ),
            ),
        
            SizedBox(height: 12.h,),
        
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 12.r),
              child: Text(
                textAlign: TextAlign.center,
                "Discover articles, save your favorites, and engage with the community.",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400
              ),),
            ),

            Spacer(),
            
            CustomButton(
              buttonName: "Get Started",
            )
          ],
        ),
      ),
    );
  }
}

