// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp();
//   }
// }

import 'package:calculator/calculator.dart';
import 'package:flutter/material.dart';

void main (){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context){
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        // home:LoginScreen(),
        // home:SignupScreen(),
          home:CalculatorScreen(),
        //home:homeScreen(),
      );

  
    }

}