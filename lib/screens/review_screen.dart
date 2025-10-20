import 'package:flutter/material.dart';
import '../models/question.dart';

class ReviewScreen extends StatelessWidget {
  final List<Question> questions;
  final Map<int, int> selectedAnswers;
  final int score;
  final String date;

  const ReviewScreen({
    super.key,
    required this.questions,
    required this.selectedAnswers,
    required this.score,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final total = questions.length;
    final percentage = (score / total * 100).toStringAsFixed(0);
    final isGood = score >= (total * 0.7);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Review'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🧾 Score Summary Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: isGood ? Colors.green.shade50 : Colors.red.shade50,
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor:
                          isGood ? Colors.green.shade100 : Colors.red.shade100,
                      child: Icon(
                        isGood ? Icons.emoji_events : Icons.error_outline,
                        color: isGood ? Colors.green : Colors.red,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Score',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        Text(
                          '$score / $total  •  $percentage%',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: isGood ? Colors.green : Colors.red,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Taken on: ${DateTime.parse(date).toLocal().toString().split('.')[0]}',
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 📋 Question-by-question review
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: questions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final q = questions[index];
                final selected = selectedAnswers[index];
                final correct = q.correctIndex;
                final isCorrect = selected == correct;

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  color:
                      isCorrect ? Colors.green.shade50 : Colors.red.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isCorrect ? Icons.check_circle : Icons.cancel,
                              color: isCorrect ? Colors.green : Colors.red,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Q${index + 1}. ${q.question}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // 🧩 Options list
                        ...List.generate(q.options.length, (optIndex) {
                          final option = q.options[optIndex];
                          final isChosen = selected == optIndex;
                          final isRight = correct == optIndex;

                          Color? tileColor;
                          IconData? icon;
                          Color? iconColor;

                          if (isRight) {
                            tileColor = Colors.green.shade100;
                            icon = Icons.check_circle_outline;
                            iconColor = Colors.green;
                          } else if (isChosen && !isRight) {
                            tileColor = Colors.red.shade100;
                            icon = Icons.cancel_outlined;
                            iconColor = Colors.red;
                          }

                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: tileColor ?? Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isChosen
                                    ? Colors.indigo
                                    : Colors.grey.shade300,
                              ),
                            ),
                            child: ListTile(
                              leading: icon != null
                                  ? Icon(icon, color: iconColor)
                                  : const Icon(Icons.circle_outlined,
                                      color: Colors.grey),
                              title: Text(
                                option,
                                style: const TextStyle(fontSize: 15),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.home),
                label: const Text('Back to Home'),
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
