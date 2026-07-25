import 'package:flutter/material.dart';
import 'counter/view/counter_page.dart';

void main() {
  runApp(const NurayaApp());
}

class NurayaApp extends StatelessWidget {
  const NurayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nuraya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        fontFamily: 'Roboto',
      ),
      home: const CounterPage(),
    );
  }
}