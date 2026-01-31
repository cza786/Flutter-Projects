import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

// Student Model
class Student {
  final int id;
  final String name;
  bool isPresent;

  Student({
    required this.id,
    required this.name,
    this.isPresent = false,
  });
}

// AttendanceModel - Extends ChangeNotifier
class AttendanceModel extends ChangeNotifier {
  final List<Student> _students = [
    Student(id: 1, name: 'Emma Rodriguez'),
    Student(id: 2, name: 'Liam Chen'),
    Student(id: 3, name: 'Sophia Patel'),
    Student(id: 4, name: 'Noah Johnson'),
    Student(id: 5, name: 'Olivia Williams'),
    Student(id: 6, name: 'Ethan Davis'),
    Student(id: 7, name: 'Ava Martinez'),
    Student(id: 8, name: 'Mason Thompson'),
    Student(id: 9, name: 'Isabella Garcia'),
    Student(id: 10, name: 'Lucas Anderson'),
  ];

  List<Student> get students => _students;

  void toggleAttendance(int id) {
    final student = _students.firstWhere((s) => s.id == id);
    student.isPresent = !student.isPresent;
    notifyListeners();
  }

  void markAllAbsent() {
    for (var student in _students) {
      student.isPresent = false;
    }
    notifyListeners();
  }

  int getPresentCount() {
    return _students.where((s) => s.isPresent).length;
  }
}

// Main App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AttendanceModel(),
      child: MaterialApp(
        title: 'Glamorous Attendance Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.purple,
          useMaterial3: true,
        ),
        home: const AttendanceHomePage(),
      ),
    );
  }
}

// Home Page
class AttendanceHomePage extends StatelessWidget {
  const AttendanceHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF3E5F5),
              Color(0xFFFCE4EC),
              Color(0xFFFFEBEE),
            ],
          ),
        ),
        child: const Column(
          children: [
            AttendanceHeader(),
            Expanded(child: StudentList()),
          ],
        ),
      ),
      floatingActionButton: const MarkAllAbsentButton(),
    );
  }
}

// Attendance Header - Uses context.select for optimized rebuilds
class AttendanceHeader extends StatelessWidget {
  const AttendanceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    // Using context.select to only listen to present count
    final presentCount = context.select<AttendanceModel, int>(
      (model) => model.getPresentCount(),
    );
    
    final totalCount = context.select<AttendanceModel, int>(
      (model) => model.students.length,
    );
    
    final percentage = totalCount > 0 ? ((presentCount / totalCount) * 100).round() : 0;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF9C27B0),
            Color(0xFFE91E63),
            Color(0xFFF44336),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.school,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Attendance Tracker',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Real-time classroom monitoring',
                          style: TextStyle(
                            color: Color(0xFFE1BEE7),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 24,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      icon: Icons.people,
                      label: 'Total',
                      value: totalCount.toString(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      icon: Icons.check_circle,
                      label: 'Present',
                      value: presentCount.toString(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      icon: Icons.percent,
                      label: 'Rate',
                      value: '$percentage%',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Stat Card Widget
class StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const StatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// Student List
class StudentList extends StatelessWidget {
  const StudentList({super.key});

  @override
  Widget build(BuildContext context) {
    // Using context.select to get students list
    final students = context.select<AttendanceModel, List<Student>>(
      (model) => model.students,
    );

    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: students.length,
      itemBuilder: (context, index) {
        return StudentRow(student: students[index]);
      },
    );
  }
}

// Student Row - Uses context.read for non-listening access
class StudentRow extends StatelessWidget {
  final Student student;

  const StudentRow({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: student.isPresent
            ? const LinearGradient(
                colors: [Color(0xFFE8F5E9), Color(0xFFB2DFDB)],
              )
            : const LinearGradient(
                colors: [Colors.white, Colors.white],
              ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: student.isPresent
              ? const Color(0xFF4CAF50)
              : const Color(0xFFE0E0E0),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: student.isPresent
                ? const Color(0xFF4CAF50).withOpacity(0.2)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // Using context.read for non-listening access
            context.read<AttendanceModel>().toggleAttendance(student.id);
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Hero(
                  tag: 'student-${student.id}',
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: student.isPresent
                          ? const LinearGradient(
                              colors: [Color(0xFF4CAF50), Color(0xFF00BCD4)],
                            )
                          : const LinearGradient(
                              colors: [Color(0xFF9C27B0), Color(0xFFE91E63)],
                            ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: student.isPresent
                              ? const Color(0xFF4CAF50).withOpacity(0.4)
                              : const Color(0xFF9C27B0).withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        student.name[0].toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF212121),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            student.isPresent
                                ? Icons.check_circle
                                : Icons.circle_outlined,
                            size: 16,
                            color: student.isPresent
                                ? const Color(0xFF4CAF50)
                                : const Color(0xFF9E9E9E),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            student.isPresent ? 'Present' : 'Absent',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: student.isPresent
                                  ? const Color(0xFF4CAF50)
                                  : const Color(0xFF9E9E9E),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 60,
                  height: 32,
                  decoration: BoxDecoration(
                    gradient: student.isPresent
                        ? const LinearGradient(
                            colors: [Color(0xFF4CAF50), Color(0xFF66BB6A)],
                          )
                        : const LinearGradient(
                            colors: [Color(0xFFBDBDBD), Color(0xFF9E9E9E)],
                          ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    children: [
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        left: student.isPresent ? 30 : 2,
                        top: 2,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Mark All Absent Button
class MarkAllAbsentButton extends StatelessWidget {
  const MarkAllAbsentButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        // Using context.read for non-listening access
        context.read<AttendanceModel>().markAllAbsent();
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.done, color: Colors.white),
                SizedBox(width: 12),
                Text('All students marked absent'),
              ],
            ),
            backgroundColor: const Color(0xFFF44336),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      },
      icon: const Icon(Icons.person_remove),
      label: const Text(
        'Mark All Absent',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
      backgroundColor: const Color(0xFFF44336),
      elevation: 8,
    );
  }
}