import 'package:allen/home_page.dart';
import 'package:allen/pallete.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  //debug wala htane ke liye

      title: 'Allen', // aap ka naam and then theame ayegi
      theme: ThemeData.light(useMaterial3: true).copyWith(  //material 3  cool dikhne ke liye
          scaffoldBackgroundColor: Pallete.whiteColor,
          appBarTheme: const AppBarTheme(
              backgroundColor: Pallete.whiteColor
          )
      ),

      home: const HomePage(),
    );
  }
}
