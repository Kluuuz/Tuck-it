import 'package:flutter/material.dart';

// Para sa App bar greeting function
Widget greetingForCurrentTime() {
  final hour = DateTime.now().hour;
  late final String greeting;
  late final IconData icon;

  if (hour >= 1 && hour <= 11) {
    greeting = 'Good Morning !!';
    icon = Icons.local_cafe;
  } else if (hour >= 12 && hour <= 17) {
    greeting = 'Good Afternoon !!';
    icon = Icons.local_drink;
  } else {
    greeting = 'Good Evening !!';
    icon = Icons.nightlight_round;
  }

  return Row(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [

    Transform.translate(
    offset: const Offset(0, -2), // negative y moves it up
    child: Icon(icon, size: 20),
    ),
    
      const SizedBox(width: 4),
      Text(greeting, 
      style: const TextStyle(
      fontFamily: 'Yrsa',
      fontSize: 30,
      fontWeight: FontWeight.w600,)),
    ],
  );
}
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
          backgroundColor: const Color(0xFFFFE7BD),
          titleSpacing: 0,
          title: greetingForCurrentTime(),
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