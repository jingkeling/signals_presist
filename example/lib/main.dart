import 'package:flutter/material.dart';

import 'pages/counter_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Signals Persist 示例',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const CounterPage(),
    );
  }
}
