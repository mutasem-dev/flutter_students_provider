import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../classes/student_provider.dart';

class StudentDetails extends StatelessWidget {
  const StudentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Student Details'),
      ),
      body: Consumer<StudentProvider>(
        builder: (context, value, child) {
          return Text(
            'Student Details:\n ${value.students[value.selectedIndex].toString()}',
            style: TextStyle(fontSize: 20),
          );
        },
      ),
    );
  }
}
