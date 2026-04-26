import 'package:flutter/material.dart';
import 'result_page.dart';
import 'dart:math';

class KuisPage extends StatefulWidget {
  @override
  _KuisPageState createState() => _KuisPageState();
}

class _KuisPageState extends State<KuisPage> {
  int currentIndex = 0;
  int score = 0;

  // 🔥 FIX: pakai nullable list
  List<int?> userAnswers = [];

  List<Map<String, dynamic>> questions = [
    {
      'question': "Apa itu Mubtada'?",
      'answers': [
        {'text': "Subjek", 'correct': true},
        {'text': "Objek", 'correct': false},
        {'text': "Keterangan", 'correct': false},
      ],
    },
    {
      'question': "Apa itu Khabar?",
      'answers': [
        {'text': "Predikat", 'correct': true},
        {'text': "Subjek", 'correct': false},
        {'text': "Objek", 'correct': false},
      ],
    },
    {
      'question': "Contoh jumlah ismiyyah adalah?",
      'answers': [
        {'text': "زَيْدٌ قَائِمٌ", 'correct': true},
        {'text': "ذَهَبَ زَيْدٌ", 'correct': false},
        {'text': "يَكْتُبُ زَيْدٌ", 'correct': false},
      ],
    },
    {
      'question':
          "Salah satu cabang dari Ilmu Bahasa Arab yang membahas tentang bagaimana menyusun kalimat yang sesuai dengan kaidah Bahasa Arab adalah?",
      'answers': [
        {'text': "Ilmu Tajwid", 'correct': false},
        {'text': "Ilmu Nahwu", 'correct': true},
        {'text': "Ilmu Sharaf", 'correct': false},
      ],
    },
    {
      'question': "Apa saja dua jenis kalimat utama dalam Bahasa Arab?",
      'answers': [
        {'text': "Marifat dan Nakirah", 'correct': false},
        {'text': "Murab dan Mabni", 'correct': false},
        {'text': "Ismiyyah dan Filiyyah", 'correct': true},
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    questions.shuffle(Random());

    // 🔥 FIX: isi list sesuai jumlah soal
    userAnswers = List.filled(questions.length, null);
  }

  // 🔥 cek semua sudah dijawab
  bool isAllAnswered() {
    return !userAnswers.contains(null);
  }

  void answerQuestion(int selectedIndex) {
    setState(() {
      // 🔥 simpan berdasarkan index soal
      userAnswers[currentIndex] = selectedIndex;

      // 🔥 hitung ulang skor
      score = 0;
      for (int i = 0; i < questions.length; i++) {
        if (userAnswers[i] != null &&
            questions[i]['answers'][userAnswers[i]]['correct']) {
          score++;
        }
      }

      // pindah soal
      if (currentIndex < questions.length - 1) {
        currentIndex++;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      currentIndex = 0;
      score = 0;
      questions.shuffle();
      userAnswers = List.filled(questions.length, null);
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    var currentQuestion = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(title: Text("Kuis Nahwu")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔥 Progress bar
            LinearProgressIndicator(
              value: (currentIndex + 1) / questions.length,
              color: Colors.blue,
              backgroundColor: Colors.grey[300],
            ),

            SizedBox(height: 20),

            Text(
              "Soal ${currentIndex + 1}/${questions.length}",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 10),

            // 🔢 NOMOR SOAL
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(questions.length, (index) {
                  bool isActive = index == currentIndex;
                  bool isAnswered = userAnswers[index] != null;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),

                        // 🔥 efek hover + klik
                        splashColor: Colors.white.withOpacity(0.3),
                        highlightColor: Colors.white.withOpacity(0.1),
                        hoverColor: Colors.white.withOpacity(0.05),

                        onTap: () {
                          setState(() {
                            currentIndex = index;
                          });
                        },

                        child: Ink(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isActive
                                ? Colors.blue
                                : isAnswered
                                ? Colors.green
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "${index + 1}",
                            style: TextStyle(
                              color: isActive || isAnswered
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            SizedBox(height: 20),

            // 🔥 CARD SOAL
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // 🧠 Soal
                  Text(
                    currentQuestion['question'],
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),

                  SizedBox(height: 20),

                  // 🔘 Jawaban
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: List.generate(currentQuestion['answers'].length, (
                      index,
                    ) {
                      bool isSelected = userAnswers[currentIndex] == index;

                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected
                              ? Colors.blue
                              : Colors.white,
                          foregroundColor: isSelected
                              ? Colors.white
                              : Colors.blue,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () => answerQuestion(index),
                        child: Text(currentQuestion['answers'][index]['text']),
                      );
                    }),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // 🔥 TOMBOL SELESAI
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isAllAnswered() ? Colors.blue : Colors.grey,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: isAllAnswered()
                    ? () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ResultPage(
                              questions: questions,
                              userAnswers: userAnswers.cast<int>(), // 🔥 aman
                              score: score,
                              restart: restartQuiz,
                            ),
                          ),
                        );
                      }
                    : () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Jawab semua soal terlebih dahulu!"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                child: Text("Selesai"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
