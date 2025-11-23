import 'package:flutter/material.dart';
import 'package:my_project/practice.dart';
// import 'package:my_project/practice.dart';
// import 'package:my_project/textformfield.dart';

// import 'package:my_project/textfield.dart';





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