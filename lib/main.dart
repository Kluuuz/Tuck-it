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

        floatingActionButton: SizedBox(
          width: 150,
          height: 50,
          child: FloatingActionButton.extended(
          onPressed: () {
            print('Add Task button pressed');
          },
          shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
          ),
          backgroundColor: const Color(0xFF432B1D),
          foregroundColor: const Color(0xFFFFE7BD), // 0xFFFFE7BD
          label: const Text('Add Task',style: TextStyle(fontSize: 17),),
          icon: const Icon(Icons.add,size: 20,),
          ),

        ),


      ),
    );
  }
}