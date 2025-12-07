import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../classes/student_provider.dart';

class StudentsList extends StatefulWidget {
  const StudentsList({super.key});

  @override
  State<StudentsList> createState() => _StudentsListState();
}

class _StudentsListState extends State<StudentsList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Students List'),
      ),
      body: Consumer<StudentProvider>(
        builder: (context, value, child) {
          return value.students.isEmpty
              ? Center(
                  child: Text(
                    'No students added yet.',
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView.builder(
                  itemCount: value.students.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListTile(
                        tileColor: Colors.deepPurple[50],
                        onTap: () {
                          value.selectedIndex = index;
                          Navigator.pushNamed(context, '/details');
                        },
                        title: Text('Name: ${value.students[index].name}'),
                        subtitle: Text(
                          'ID: ${value.students[index].id}, Age:${value.students[index].age}',
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            value.removeStudent(value.students[index]);
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}
