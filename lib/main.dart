import 'package:flutter/material.dart';
import 'package:pahadishaadi/components/homepage/Home.dart';
import 'package:pahadishaadi/components/loginpage/Loginpage.dart';
import 'package:pahadishaadi/components/splash/Splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 244, 244, 244)),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}
