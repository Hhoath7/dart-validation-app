import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';

class CourseScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Courses (Offline-First)')),
      body: Consumer<CourseProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.errorMessage, textAlign: TextAlign.center, style: TextStyle(color: Colors.red)),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => provider.fetchCourses(),
                    child: Text('Retry'),
                  )
                ],
              ),
            );
          }

          if (provider.courses.isEmpty) {
            return Center(child: Text('No courses available.'));
          }

          return RefreshIndicator(
            onRefresh: () => provider.fetchCourses(),
            child: ListView.builder(
              itemCount: provider.courses.length,
              itemBuilder: (context, index) {
                final course = provider.courses[index];
                return ListTile(
                  title: Text(course.title, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(course.description),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => provider.deleteCourse(course),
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