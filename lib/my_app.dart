import 'package:flutter/material.dart';
import 'package:my_project/Practice.dart';
// import 'package:my_project/gridview_count.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Practice(),
      title: 'my project',
      debugShowCheckedModeBanner: false,
      
      );
  }
}