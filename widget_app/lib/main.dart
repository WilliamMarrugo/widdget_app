import 'package:flutter/material.dart';
import 'package:widget_app/config/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  void _toggleTheme() {
    setState(() {
      AppTheme.switchTheme();
    });
  }

  void _changeColor(int index) {
    setState(() {
      AppTheme.changeColor(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.getTheme(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Control de Tema y Color"),
          actions: [
            IconButton(
              icon: const Icon(Icons.brightness_6),
              onPressed: _toggleTheme,
            ),
          ],
        ),
        body: Center(
          child: DropdownButton<int>(
            value: AppTheme.selectedColorIndex,
            items: List.generate(
              AppTheme.customColors.length,
              (index) => DropdownMenuItem(
                value: index,
                child: Text(
                  "Color ${index + 1}",
                  style: TextStyle(color: AppTheme.customColors[index]),
                ),
              ),
            ),
            onChanged: (value) {
              if (value != null) {
                _changeColor(value);
              }
            },
          ),
        ),
      ),
    );
  }
}
