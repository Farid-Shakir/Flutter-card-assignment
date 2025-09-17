import 'package:flutter/material.dart';

void main() {
  runApp(StudentCardApp());
}

class StudentCardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentListScreen(),
    );
  }
}

class Student {
  final String name;
  final String id;
  final String course;
  final String imageUrl;

  Student({
    required this.name,
    required this.id,
    required this.course,
    required this.imageUrl,
  });
}

class StudentListScreen extends StatelessWidget {
  final List<Student> students = [
    Student(
      name: "Ali Khan",
      id: "STU001",
      course: "Computer Science",
      imageUrl: "https://randomuser.me/api/portraits/men/1.jpg",
    ),
    Student(
      name: "Sara Ahmad",
      id: "STU002",
      course: "Software Engineering",
      imageUrl: "https://randomuser.me/api/portraits/women/2.jpg",
    ),
    Student(
      name: "Omar Farid",
      id: "STU003",
      course: "Information Technology",
      imageUrl: "https://randomuser.me/api/portraits/men/3.jpg",
    ),
    Student(
      name: "Fatima Noor",
      id: "STU004",
      course: "Data Science",
      imageUrl: "https://randomuser.me/api/portraits/women/4.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Profiles"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Card(
            elevation: 5,
            margin: EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(student.imageUrl),
                radius: 28,
              ),
              title: Text(
                student.name,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              subtitle: Text("${student.course} \nID: ${student.id}"),
              isThreeLine: true,
              trailing: Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StudentDetailScreen(student: student),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class StudentDetailScreen extends StatelessWidget {
  final Student student;

  StudentDetailScreen({required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(student.name),
      ),
      body: Center(
        child: Card(
          elevation: 8,
          margin: EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(student.imageUrl),
                  radius: 50,
                ),
                SizedBox(height: 20),
                Text(
                  student.name,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text("ID: ${student.id}", style: TextStyle(fontSize: 16)),
                Text("Course: ${student.course}",
                    style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
