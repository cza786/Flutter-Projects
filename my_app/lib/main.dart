  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Record Management',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _studentIdController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _cgpaController = TextEditingController();
  final TextEditingController _semesterController = TextEditingController();

  List<Student> _students = [];
  Student? _selectedStudent;

  @override
  void initState() {
    super.initState();
    _refreshStudentList();
  }

  Future<void> _refreshStudentList() async {
    final students = await _databaseHelper.getStudents();
    setState(() {
      _students = students;
    });
  }

  void _clearForm() {
    _nameController.clear();
    _studentIdController.clear();
    _ageController.clear();
    _cgpaController.clear();
    _semesterController.clear();
    setState(() {
      _selectedStudent = null;
    });
  }

  void _loadStudentData(Student student) {
    _nameController.text = student.name;
    _studentIdController.text = student.studentId;
    _ageController.text = student.age.toString();
    _cgpaController.text = student.cgpa.toString();
    _semesterController.text = student.semester;
    setState(() {
      _selectedStudent = student;
    });
  }

  Future<void> _addStudent() async {
    if (_formKey.currentState!.validate()) {
      final student = Student(
        name: _nameController.text,
        studentId: _studentIdController.text,
        age: int.parse(_ageController.text),
        cgpa: double.parse(_cgpaController.text),
        semester: _semesterController.text,
      );
      await _databaseHelper.insertStudent(student);
      _clearForm();
      _refreshStudentList();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student added successfully')),
      );
    }
  }

  Future<void> _updateStudent() async {
    if (_formKey.currentState!.validate() && _selectedStudent != null) {
      final student = Student(
        id: _selectedStudent!.id,
        name: _nameController.text,
        studentId: _studentIdController.text,
        age: int.parse(_ageController.text),
        cgpa: double.parse(_cgpaController.text),
        semester: _semesterController.text,
      );
      await _databaseHelper.updateStudent(student);
      _clearForm();
      _refreshStudentList();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student updated successfully')),
      );
    }
  }

  Future<void> _deleteStudent(int id) async {
    await _databaseHelper.deleteStudent(id);
    _refreshStudentList();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Student deleted successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Record Management'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Student Name'),
                    validator: (value) =>
                        value!.isEmpty ? 'Please enter name' : null,
                  ),
                  TextFormField(
                    controller: _studentIdController,
                    decoration: const InputDecoration(labelText: 'Student ID'),
                    validator: (value) =>
                        value!.isEmpty ? 'Please enter ID' : null,
                  ),
                  TextFormField(
                    controller: _ageController,
                    decoration: const InputDecoration(labelText: 'Age'),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value!.isEmpty ? 'Please enter age' : null,
                  ),
                  TextFormField(
                    controller: _cgpaController,
                    decoration: const InputDecoration(labelText: 'CGPA'),
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    validator: (value) =>
                        value!.isEmpty ? 'Please enter CGPA' : null,
                  ),
                  TextFormField(
                    controller: _semesterController,
                    decoration: const InputDecoration(labelText: 'Semester'),
                    validator: (value) =>
                        value!.isEmpty ? 'Please enter semester' : null,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: _selectedStudent == null ? _addStudent : null,
                        child: const Text('Insert Record'),
                      ),
                      ElevatedButton(
                        onPressed: _selectedStudent != null ? _updateStudent : null,
                        child: const Text('Update Record'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),
            const Text(
              'Student List',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return ListTile(
                  title: Text(student.name),
                  subtitle: Text('ID: ${student.studentId}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _loadStudentData(student),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteStudent(student.id!),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}