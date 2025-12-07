import 'package:flutter/material.dart';
import '../classes/student.dart';

class StudentProvider extends ChangeNotifier {
  final List<Student> _students = [];
  int selectedIndex = -1;
  List<Student> get students => _students;

  void addStudent(Student student) {
    _students.add(student);
    notifyListeners();
  }

  void removeStudent(Student student) {
    _students.remove(student);
    notifyListeners();
  }
}
