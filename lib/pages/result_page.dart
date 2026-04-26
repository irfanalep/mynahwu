import 'package:flutter/material.dart';
import 'kuis_page.dart';

class ResultPage extends StatelessWidget {
  final List<Map<String, dynamic>> questions;
  final List<int> userAnswers;
  final int score;
  final VoidCallback restart;

  const ResultPage({
    super.key,
    required this.questions,
    required this.userAnswers,
    required this.score,
    required this.restart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hasil Kuis")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔥 HEADER SKOR
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text("Skor Kamu", style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 5),
                  Text(
                    "$score / ${questions.length}",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // 🔥 LIST HASIL
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  var q = questions[index];
                  var answers = q['answers'] as List;

                  int userIndex = userAnswers[index];

                  var correctAnswer = answers.firstWhere(
                    (a) => a['correct'] == true,
                  )['text'];

                  var userAnswer = answers[userIndex]['text'];

                  bool isCorrect = answers[userIndex]['correct'] == true;

                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          q['question'],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        SizedBox(height: 8),

                        Text("Jawaban kamu: $userAnswer"),
                        Text("Jawaban benar: $correctAnswer"),

                        SizedBox(height: 8),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(
                              isCorrect ? Icons.check_circle : Icons.cancel,
                              color: isCorrect ? Colors.green : Colors.red,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // 🔥 BUTTON
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => KuisPage()),
                      );
                    },
                    child: Text("Ulangi"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Keluar"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
