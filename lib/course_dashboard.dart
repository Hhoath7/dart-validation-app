import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// --- 1. MODEL LAYER ---
class Course {
  int? id;
  String title;
  String description;

  Course({this.id, required this.title, required this.description});

  // Convert JSON to Object
  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      // JSONPlaceholder uses 'body', we map it to 'description'
      description: json['body'], 
    );
  }

  // Convert Object to JSON for POST/PUT
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': description,
      'userId': 1, 
    };
  }
}

// --- 2. SERVICE LAYER ---
// Architecture Requirement: Separate API logic from UI
class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  // Read (GET)
  Future<List<Course>> fetchCourses() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      // Limiting to 10 for display purposes
      return data.take(10).map((json) => Course.fromJson(json)).toList(); 
    } else {
      throw Exception('Failed to load courses');
    }
  }

  // Create (POST)
  Future<Course> addCourse(Course course) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-type': 'application/json; charset=UTF-8'},
      body: jsonEncode(course.toJson()),
    );
    if (response.statusCode == 201) {
      return Course.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add course');
    }
  }

  // Update (PUT)
  Future<Course> updateCourse(Course course) async {
    final response = await http.put(
      Uri.parse('$baseUrl/${course.id}'),
      headers: {'Content-type': 'application/json; charset=UTF-8'},
      body: jsonEncode(course.toJson()),
    );
    if (response.statusCode == 200) {
      return Course.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update course');
    }
  }

  // Delete (DELETE)
  Future<void> deleteCourse(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete course');
    }
  }
}

// --- 3. UI LAYER ---
class CourseDashboard extends StatefulWidget {
  @override
  _CourseDashboardState createState() => _CourseDashboardState();
}

class _CourseDashboardState extends State<CourseDashboard> {
  final ApiService apiService = ApiService();
  List<Course> courses = [];
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadCourses();
  }

  // Fetch data and handle state
  Future<void> loadCourses() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      final fetchedCourses = await apiService.fetchCourses();
      setState(() => courses = fetchedCourses);
    } catch (e) {
      setState(() => errorMessage = e.toString());
    } finally {
      setState(() => isLoading = false);
    }
  }

  // Handle Create and Update dialog
  void showCourseForm({Course? existingCourse, int? index}) {
    final titleController = TextEditingController(text: existingCourse?.title ?? '');
    final descController = TextEditingController(text: existingCourse?.description ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(existingCourse == null ? 'Add Course' : 'Edit Course'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: InputDecoration(labelText: 'Course Title')),
            TextField(controller: descController, decoration: InputDecoration(labelText: 'Description')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              setState(() => isLoading = true);
              
              final courseData = Course(
                id: existingCourse?.id,
                title: titleController.text,
                description: descController.text,
              );

              try {
                if (existingCourse == null) {
                  // POST
                  final newCourse = await apiService.addCourse(courseData);
                  setState(() => courses.insert(0, newCourse)); // Update UI
                } else {
                  // PUT
                  final updatedCourse = await apiService.updateCourse(courseData);
                  setState(() => courses[index!] = updatedCourse); // Update UI
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
              } finally {
                setState(() => isLoading = false);
              }
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  // Handle Delete confirmation
  void confirmDelete(int id, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Course'),
        content: Text('Are you sure you want to delete this course?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(context);
              setState(() => isLoading = true);
              try {
                await apiService.deleteCourse(id);
                setState(() => courses.removeAt(index)); // Remove from UI
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
              } finally {
                setState(() => isLoading = false);
              }
            },
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Course API Dashboard'),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: loadCourses),
        ],
      ),
      body: isLoading 
          ? Center(child: CircularProgressIndicator()) // Loading State
          : errorMessage != null
              ? Center(child: Text(errorMessage!, style: TextStyle(color: Colors.red))) // Error State
              : ListView.builder(
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    final course = courses[index];
                    return Card(
                      margin: EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(course.title, style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('ID: ${course.id}\n${course.description}', maxLines: 2),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => showCourseForm(existingCourse: course, index: index),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => confirmDelete(course.id!, index),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showCourseForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}