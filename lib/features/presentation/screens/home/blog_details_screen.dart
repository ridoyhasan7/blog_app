import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BlogDetailsScreen extends StatelessWidget {
  const BlogDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){},
           icon: Icon(Icons.bookmark))
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 320.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage("assets/images/bloog_Details.png"),
                  fit : BoxFit.cover
                  ),
                ),
              ),
          
              SizedBox(height: 18.h,),
          
            Text("Title", style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold
            ),),
          
            SizedBox(height: 18.h,),
          
               // <<-------- User Information --------------------->> 
          
            ListTile(
              leading: CircleAvatar(
                child: ClipRRect(borderRadius: BorderRadius.circular(50.r),
                child: Image.asset('name'),
                ),
              ),
              title: Text("Author"),
              subtitle: Text("User Name"),
            ),
          
          
              // <<------------- Post / Blog Details ----------->>
            Container(
              child: Text("In a world increasingly aware of its environmental footprint, the concept of sustainable living has moved from a niche lifestyle to a mainstream necessity. This article explores the innovative approaches and technologies that are shaping a greener future, from renewable energy solutions to eco-friendly consumer products."),
            ),
          
            SizedBox(height: 18.h,),
          
            Row(
              children: [
                IconButton(onPressed: (){},
                 icon: Icon(Icons.favorite)),
                IconButton(onPressed: (){},
                 icon: Icon(Icons.insert_comment_outlined))
              ],
            ),
          
            SizedBox(height: 18.h,),
          
            Text("Comments",style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold
            ),),
          
            ListTile(
              leading:CircleAvatar(
                child: ClipRRect(
                  
                  borderRadius: BorderRadius.circular(50.r),
                child: Image.asset('name'),
                ),
              ),
              title: Text("User Name "),
              subtitle: Text("User Comments"),
            ),
          
            Row(
              
              children: [
                Container(
                  height: 50.h,
                  width: 50.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage('assets/icons/user3.png'))
                  ),
                ),
                Expanded(
                  child: TextField(
                     decoration: InputDecoration(
                            hintText: "Write your comment",
                            filled: true,
                            fillColor: Color(0xff292E38),
                            contentPadding: EdgeInsets.symmetric(horizontal: 10),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide.none
                            )
                          ),
                  ),
                )
              ],
            )
          
            ],
          ),
        ),
      ),

    );
  }
}