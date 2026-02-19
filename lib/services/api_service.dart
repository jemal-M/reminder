import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/reminder.dart';


class ApiService {
    String baseUrl = 'http://localhost:3000';

   Future<List<Reminder>> getReminders() async {
    final response = await http.get(Uri.parse('$baseUrl/reminders'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((item) => Reminder.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load reminders');
    }
  }

   Future<void> addReminder(Reminder reminder) async {
    final response = await http.post(
      Uri.parse('$baseUrl/reminders'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(reminder.toJson()),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to add reminder');
    }
  }
   Future<void> deleteReminder(int id) async {
    final response= await http.delete(Uri.parse('$baseUrl/reminders/$id'));
    if(response.statusCode!=200){
      throw Exception('Failed to delete reminder');
    }
    
}

 Future<void> updateReminder(int id, Reminder reminder) async {
    final response = await http.put(
      Uri.parse('$baseUrl/reminders/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(reminder.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update reminder');
    }
  }
}