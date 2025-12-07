import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../classes/student.dart';
import '../classes/student_provider.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

TextEditingController nameController = TextEditingController();
TextEditingController idController = TextEditingController();
TextEditingController ageController = TextEditingController();

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Add students'),
      ),
      body: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(labelText: 'Student Name'),
          ),
          TextField(
            controller: idController,
            decoration: InputDecoration(labelText: 'Student id'),
          ),
          TextField(
            controller: ageController,
            decoration: InputDecoration(labelText: 'age'),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Add student logic here
              String name = nameController.text;
              String id = idController.text;
              int age = int.tryParse(ageController.text) ?? 0;
              Student newStudent = Student(name: name, id: id, age: age);
              context.read<StudentProvider>().addStudent(newStudent);
              nameController.clear();
              idController.clear();
              ageController.clear();
            },
            child: Text('Add Student'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/students_list');
        },
        child: Icon(Icons.list),
      ),
    );
  }
}
