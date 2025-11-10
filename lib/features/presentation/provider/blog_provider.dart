import 'package:blog_post_app/features/authentication/data/model/data_model.dart';
import 'package:flutter/material.dart';

class BlogProvider extends ChangeNotifier{

  final List<BlogModel> blogs = [
    BlogModel(
      category: "Technology",
      title: "The Future of AI in Software Development",
      subtitle: "Explore how AI is transforming software development, from code generation to automated testing.",
      image: "assets/images/blog1.png" ),

    BlogModel(
      category: "Design",
      title: "Mastering User Interface Design Principles",
      subtitle: "Learn essential UI design principles to create intuitive and engaging user interfaces.",
      image: "assets/images/blog2.png" ),

    BlogModel(
      category: "Productivity",
      title: "Time Management Techniques for Professionals",
      subtitle: "Discover effective time management strategies to boost your productivity and achieve your goals.",
      image: "assets/images/blog3.png" ),

    BlogModel(
      category: "Career",
      title: "Building a Strong Professional Network",
      subtitle: "Tips for expanding your professional network and leveraging connections for career growth.",
      image: "assets/images/blog4.png" ),

  ]; 

   List<BlogModel> bookmarklist = [];

   bool isBookMarked (BlogModel blog){
    return bookmarklist.contains(blog);
   }

   void toggleBookMark (BlogModel blog){
    if (bookmarklist.contains(blog)){
      bookmarklist.remove(blog);
    } else {
      bookmarklist.add(blog);
    }
   }







}