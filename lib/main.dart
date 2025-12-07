import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../classes/student_provider.dart';
import '../pages/main_page.dart';
import '../pages/student_details.dart';
import '../pages/students_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StudentProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Students app',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        routes: {
          '/': (context) => const MainPage(),
          '/students_list': (context) => StudentsList(),
          '/details': (context) => StudentDetails(),
        },
      ),
    );
  }
}
