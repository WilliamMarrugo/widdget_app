import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  bool isDarkMode = false;
  HomeScreen({super.key, required this.isDarkMode});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    int colorespecial;
    return Scaffold(
      appBar: AppBar(
        title: Text('widget app'),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.dark_mode))],
      ),
      body: Center(
        child: Column(
          children: [
            Text('Hello World'),
            FilledButton(onPressed: () {}, child: Text('Click me')),
            DropdownButton<int>(
              items: [
                DropdownMenuItem<int>(child: Text('morado'), value: 1),
                DropdownMenuItem<int>(child: Text('azul'), value: 2),
                DropdownMenuItem<int>(child: Text('teal'), value: 3),
              ],
              onChanged: (int? newColor) {
                colorespecial = newColor!;
              },
            ),
          ],
        ),
      ),
    );
  }
}
