import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/question.dart';

class QuestionLoader {
  static Future<List<Question>> loadQuestions() async {
    // Load JSON string from assets
    final String jsonString = await rootBundle.loadString('assets/data/questions.json');

    // Decode JSON string into a List of maps
    final List<dynamic> jsonList = json.decode(jsonString);

    // Convert each map to a Question
    return jsonList.map((e) => Question.fromJson(e)).toList();
  }
}
