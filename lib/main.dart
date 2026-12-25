import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tuck-it',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Tuck-it'),
          leading: const Icon(Icons.menu),

        ),
        body: const Center(
          child: Text('Hello, World!'),
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Add your onPressed logic here
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}