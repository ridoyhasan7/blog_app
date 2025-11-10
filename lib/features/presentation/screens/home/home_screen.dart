import 'package:blog_post_app/core/widgets/blog_card.dart';
import 'package:blog_post_app/features/authentication/data/model/data_model.dart';
import 'package:blog_post_app/features/presentation/provider/blog_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/src/route.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
    const HomeScreen({super.key, required StatefulNavigationShell navigationShell,});

    
  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<BlogProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Blog",style: TextStyle(
          fontWeight: FontWeight.bold
        ),),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){},
           icon: Icon(Icons.search))
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Blog"),
        BottomNavigationBarItem(icon: Icon(Icons.bookmarks), label: "Bookmarks"),
        BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Profile"),

      ]),

    body: Padding(
      padding: const EdgeInsets.all(16),
      child:  ListView.separated(
        separatorBuilder: (context, index) => SizedBox(height: 32.h,),
        itemCount: provider.blogs.length,
        itemBuilder: (context , index){
          final blog = provider.blogs[index];
        return BlogCard(blog: blog);
      })
    ),

    );
  }
}

