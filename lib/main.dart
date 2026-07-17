// import 'package:flutter/material.dart';
// import 'package:flutter_application_2/color_page.dart';
// // void main() {
// //   runApp(const MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return const MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: ColorPage(),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:flutter_application_2/stopwatch/stopwatch.dart';

// void main() {
//   runApp(const StopwatchExample());
// }

// class Stopwatchexample extends StatelessWidget {
//   const Stopwatchexample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }


import 'package:flutter/material.dart'; 
import 'package:flutter_application_2/stopwatch/stopwatch.dart'; 
// import 'package:flutter_application_2/color_page/color_page.dart'; 

void main() { 
  runApp(const StopwatchRun()); 
  } 
  class StopwatchRun extends StatelessWidget { 
    const StopwatchRun({super.key}); 
    
    @override 
    Widget build(BuildContext context) { 
      return const MaterialApp( debugShowCheckedModeBanner: false, home:StopwatchExample() ); 
    } 
  }