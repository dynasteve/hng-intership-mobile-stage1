import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/question_loader.dart';
import '../models/question.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> _questions = [];
  Map<int, int> _selectedAnswers = {}; // questionIndex -> selected option index
  int _currentIndex = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuiz();
  }

  Future<void> _loadQuiz() async {
    final allQuestions = await QuestionLoader.loadQuestions();

    // Shuffle and pick 10 random questions
    allQuestions.shuffle(Random());
    _questions = allQuestions.take(10).toList();

    setState(() => _isLoading = false);
  }

  void _selectAnswer(int optionIndex) {
    setState(() {
      _selectedAnswers[_currentIndex] = optionIndex;
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() => _currentIndex++);
    }
  }

  void _previousQuestion() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    }
  }

  Future<void> _submitQuiz() async {
    int score = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_selectedAnswers[i] == _questions[i].correctIndex) {
        score++;
      }
    }

    // Save quiz result + data to local storage
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList('quiz_history') ?? [];

    final result = {
      'date': DateTime.now().toIso8601String(),
      'score': score,
      'total': _questions.length,
      'questions': _questions.map((q) => q.toJson()).toList(),
      // Convert int keys to string keys for JSON encoding
      'selectedAnswers': _selectedAnswers.map((k, v) => MapEntry(k.toString(), v)),
    };

    history.add(jsonEncode(result));
    await prefs.setStringList('quiz_history', history);

    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            questions: _questions,
            selectedAnswers: _selectedAnswers,
          ),
        ),
      );
    }
  }

  @override
    Widget build(BuildContext context) {
      if (_isLoading) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      }

      final question = _questions[_currentIndex];
      final progress = (_currentIndex + 1) / _questions.length;

      return Scaffold(
        appBar: AppBar(
          title: Text('Question ${_currentIndex + 1} of ${_questions.length}'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LinearProgressIndicator(
                value: progress,
                color: Colors.indigo,
                backgroundColor: Colors.indigo.shade100,
              ),
              const SizedBox(height: 20),
              Text(
                question.question,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ...List.generate(question.options.length, (index) {
                final option = question.options[index];
                final isSelected = _selectedAnswers[_currentIndex] == index;
                return GestureDetector(
                  onTap: () => _selectAnswer(index),
                  child: Card(
                    color: isSelected ? Colors.indigo.shade100 : Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: Colors.indigo,
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(option, style: const TextStyle(fontSize: 16))),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentIndex > 0)
                    OutlinedButton.icon(
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous'),
                      onPressed: _previousQuestion,
                    ),
                  if (_currentIndex < _questions.length - 1)
                    ElevatedButton.icon(
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                      onPressed: _nextQuestion,
                    )
                  else
                    ElevatedButton.icon(
                      icon: const Icon(Icons.check),
                      label: const Text('Submit'),
                      onPressed: _submitQuiz,
                    ),
                ],
              ),
            ],
          ),
        ),
      );
    }

}
