import 'package:blog_post_app/features/authentication/data/model/data_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BlogCard extends StatelessWidget {
  
  final BlogModel blog ;

  BlogCard({
    super.key,
    required this.blog
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 2,
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text( blog.category , style: TextStyle(
                    color: Color(0xff9EA6BA)
                  ), ),
                  Text(blog.title ,style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                  Text(blog.subtitle , style: TextStyle(color: Color(0xff9EA6BA)),)
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                image: DecorationImage(image: AssetImage(
                  blog.image
                ), fit: BoxFit.cover
                )
              ),
            ),
          )
        ],
      ),
    );
  }
}