import 'package:flutter/material.dart';
import 'package:sit21_w2_24/rectangle.dart';
import 'package:sit21_w2_24/circumference.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'คำนวนพื้นที่',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/': (context) => MyHomePage(),
        '/Rectangle': (context) => Rectangle(),
        '/circumference': (context) => circumference(),
      },
      initialRoute: '/',
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/Rectangle'),
                child: Text("คำนวนพื้นที่สี่เหลี่ยม"),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent.shade200,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/circumference'),
                child: Text("คำนวนเส้นรอบวงวงกลม"),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.pinkAccent.shade200,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
