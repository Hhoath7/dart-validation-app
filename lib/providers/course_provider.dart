import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../repositories/course_repository.dart';

class CourseProvider with ChangeNotifier {
  final CourseRepository _repository = CourseRepository();
  
  List<Course> _courses = [];
  bool _isLoading = true;
  String _errorMessage = '';

  List<Course> get courses => _courses;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  CourseProvider() {
    fetchCourses();
  }

  Future<void> fetchCourses() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _courses = await _repository.getCourses();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Optimistic UI Update for Deletion
  Future<void> deleteCourse(Course course) async {
    // 1. Optimistically remove from UI immediately
    final int index = _courses.indexOf(course);
    _courses.remove(course);
    notifyListeners();

    try {
      // 2. Attempt API deletion
      await _repository.deleteCourse(course.id);
    } catch (e) {
      // 3. Rollback changes if API request fails
      _courses.insert(index, course);
      _errorMessage = "Failed to delete. Course restored.";
      notifyListeners();
    }
  }
}