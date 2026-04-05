import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/lead_model.dart';

class ApiService {
  Future<List<Lead>> fetchLeads() async {
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((item) => Lead.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load leads');
    }
  }
}
