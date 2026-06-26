import 'dart:convert';
import 'package:hive/hive.dart';
import '../models/course_model.dart';
import '../services/api_service.dart';

class CourseRepository {
  final ApiService apiService = ApiService();
  final String boxName = 'coursesBox';

  Future<List<Course>> getCourses() async {
    // Access the globally opened box instantly
    final box = Hive.box(boxName);

    try {
      // 1. Try fetching live data from MockAPI
      List<Course> courses = await apiService.fetchCourses();
      
      // 2. Cache data locally
      final encodedData = jsonEncode(courses.map((c) => c.toJson()).toList());
      await box.put('cached_courses', encodedData);
      
      return courses;
    } catch (e) {
      // 3. Fallback to local cache if offline or API is unreachable
      if (box.containsKey('cached_courses')) {
        final cachedData = box.get('cached_courses') as String;
        List decoded = jsonDecode(cachedData);
        return decoded.map((item) => Course.fromJson(item)).toList();
      } else {
        throw Exception("API unreachable and no local cache found. Please connect to the internet once to load data.");
      }
    }
  }

  Future<void> deleteCourse(String id) async {
    await apiService.deleteCourse(id);
  }
}