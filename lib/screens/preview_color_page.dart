import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';

class PreviewColorPage extends StatelessWidget {
  const PreviewColorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorProvider = context.watch<ColorProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Preview Favorite Color')),
      body: Center(
        child: Container(
          height: 200,
          width: 200,
          color: colorProvider.favoriteColor,
        ),
      ),
    );
  }
}