import 'package:flutter/material.dart';
import 'package:sayer/app/view/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF0050e5c);
    const backgroundColor = Color(0xFFFFFFFF);
    const textColor = Color(0xFF4A4A4A);
    return MaterialApp(
      title: 'Sayer',
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: primary, primary: primary, secondary: primary),
          scaffoldBackgroundColor: backgroundColor,
          textTheme:
              Theme.of(context).textTheme.apply(bodyColor: textColor, displayColor: textColor, fontFamily: 'Gilroy'),
          bottomSheetTheme: const BottomSheetThemeData(
            backgroundColor: Colors.white,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 54),
            backgroundColor: primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, fontFamily: 'Gilroy'),
          ))),
      home: const LoginPage(),
    );
  }
}
