import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/course_model.dart';

class ApiService {
  
  final String baseUrl = 'https://664b598da300e8795d4501a7.mockapi.io/courses';

  Future<List<Course>> fetchCourses() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((json) => Course.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load courses from API');
    }
  }

  Future<void> deleteCourse(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete course');
    }
  }
}