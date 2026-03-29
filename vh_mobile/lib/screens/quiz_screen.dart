import 'package:flutter/material.dart';
import '../theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({Key? key}) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int score = 0;
  bool isFinished = false;

  final List<Map<String, dynamic>> questions = [
    {
      "q": "You get a ₹10,000 bonus. What do you do?",
      "a": [
        {"text": "Invest 80% immediately", "score": 3},
        {"text": "Save half, spend half", "score": 2},
        {"text": "Buy that new gadget I wanted", "score": 1},
      ]
    },
    {
      "q": "How do you track your expenses?",
      "a": [
        {"text": "I budget every single rupee", "score": 3},
        {"text": "I have rough mental limits", "score": 2},
        {"text": "Tracking? Sounds stressful", "score": 1},
      ]
    },
    {
      "q": "What's your view on retirement?",
      "a": [
        {"text": "I want to retire by 45", "score": 3},
        {"text": "Standard retirement at 60 is fine", "score": 2},
        {"text": "I'll never retire (or I can't afford to)", "score": 1},
      ]
    }
  ];

  void _answer(int s) {
    setState(() {
      score += s;
      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
      } else {
        isFinished = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isFinished) {
      String result = score >= 8 ? "Smart Saver 😎" : (score >= 5 ? "Balanced Budgeter 🧐" : "Impulse Spender 😰");
      return Scaffold(
        appBar: AppBar(title: const Text("Your Result")),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Your Financial Persona is...", style: TextStyle(color: Colors.grey, fontSize: 18)),
                const SizedBox(height: 16),
                Text(result, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppTheme.accentColor)),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Return to Dashboard"),
                )
              ],
            ),
          ),
        ),
      );
    }

    var q = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(title: Text("Question ${currentQuestion + 1} of ${questions.length}")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),
            Text(q['q'], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 48),
            ...List.generate(q['a'].length, (i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.cardColor,
                    padding: const EdgeInsets.symmetric(vertical: 24),
                  ),
                  onPressed: () => _answer(q['a'][i]['score']),
                  child: Text(q['a'][i]['text'], style: const TextStyle(fontSize: 16)),
                ),
              );
            }),
          ],
        ),
      ),
    ),
  );
  }
}
