import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/color_provider.dart';
import 'screens/select_color_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ColorProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SelectColorPage(),
    );
  }
}