import 'package:blog_post_app/features/presentation/provider/blog_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  @override
  Widget build(BuildContext context) {

    final bookMarkProvider = Provider.of<BlogProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Bookmarks"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.search),
                labelText: "Search bookmarks"
              ),
            ),
            ListView.separated(
            
              separatorBuilder: (context, index) => SizedBox(height: 32.h,),
              itemCount: bookMarkProvider.bookmarklist.length,
              itemBuilder: (context , index ){
                final bookmark = bookMarkProvider.bookmarklist[index];
                return Card(
                  child: Row(
                    children: [
                      Container(
                        height: 56.h,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage(bookmark.image),
                          fit: BoxFit.cover ,
                          )
                        ),
                      ),
                      Container(
                        height: 56.h,
                        child: Column(
                          children: [
                            Text(bookmark.title),
                            Text(bookmark.subtitle)
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            )
          
          ]
        ),
      ),

    );
  }
}