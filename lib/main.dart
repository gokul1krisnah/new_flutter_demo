import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dialogue & Alert Message!'),
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Click Here'),
          onPressed: () {
            showDialog(
              context: context,
              builder: (dialogContext) {  
                return AlertDialog(
                  title: const Text('Alert!'),
                  content: const Text('This Is A Warning Message'),
                  actions: [
                    TextButton(
                      child: const Text('OK'),
                      onPressed: () {
                        Navigator.of(dialogContext).pop(); 
                      },
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}


