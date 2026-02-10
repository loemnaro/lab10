import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';
import 'preview_color_page.dart';

class SelectColorPage extends StatelessWidget {
  const SelectColorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorProvider = context.watch<ColorProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Select Favorite Color')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: colorProvider.favoriteColor,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 20),

            /// ✅ CENTERED COLORS
            Wrap(
              alignment: WrapAlignment.center, // ⭐ fix here
              spacing: 12,
              runSpacing: 12,
              children: [
                _colorButton(context, Colors.red),
                _colorButton(context, Colors.green),
                _colorButton(context, Colors.blue),
                _colorButton(context, Colors.orange),
                _colorButton(context, Colors.purple),
              ],
            ),

            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PreviewColorPage(),
                  ),
                );
              },
              child: const Text('Go to Preview Page'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorButton(BuildContext context, Color color) {
    return GestureDetector(
      onTap: () {
        context.read<ColorProvider>().setColor(color);
      },
      child: Container(
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black12, width: 2),
        ),
      ),
    );
  }
}