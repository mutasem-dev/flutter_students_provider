class Student {
  String name;
  String id;
  int age;
  Student({required this.name, required this.id, required this.age});
  @override
  String toString() {
    return 'Name: $name, ID: $id, Age: $age';
  }
}
