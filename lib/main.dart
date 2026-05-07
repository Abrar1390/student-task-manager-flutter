// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:abrar_oel/providers/task_provider.dart';
import 'package:abrar_oel/screens/home_screen.dart'; // Ensure this points to your home screen

void main() {
  // CRITICAL: Tells Flutter to bind to the device hardware before starting the app.
  // Required because SharedPreferences communicates natively with Android/iOS.
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    ChangeNotifierProvider(
      // CRITICAL: The ..initializeTasks() tells the Provider to read the hard drive immediately upon creation.
      create: (context) => TaskProvider()..initializeTasks(),
      child: const SmartTaskManagerApp(),
    ),
  );
}

class SmartTaskManagerApp extends StatelessWidget {
  const SmartTaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Abrar's Task Manager",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const TaskHomeScreen(),
    );
  }
}