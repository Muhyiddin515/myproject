import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/plant.dart';
import '../models/user.dart';

class QuizPage extends StatefulWidget {
  final Plant plant;
  final User user;

  const QuizPage({
    super.key,
    required this.plant,
    required this.user,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final List<Map<String, dynamic>> _allQuestions = [
    {
      'question': 'How often should you water a cactus?',
      'options': ['Every day', 'Once per week', 'Every 2–3 days', 'Never'],
      'answerIndex': 1,
    },
    {
      'question': 'Which plant needs full sunlight?',
      'options': ['Fern', 'Cactus', 'Sunflower', 'Moss'],
      'answerIndex': 2,
    },
    {
      'question': 'Good temperature for indoor plants?',
      'options': ['0–5°C', '18–25°C', '35–45°C', 'Any'],
      'answerIndex': 1,
    },
    {
      'question': 'Which plant prefers shade?',
      'options': ['Cactus', 'Sunflower', 'Fern', 'Palm'],
      'answerIndex': 2,
    },
    {
      'question': 'Overwatering mainly affects?',
      'options': ['Leaves', 'Roots', 'Flowers', 'Stem'],
      'answerIndex': 1,
    },
  ];

  late List<Map<String, dynamic>> _questions; // 3 random
  int _current = 0;
  int _selected = -1;
  int _score = 0;
  bool _checked = false;
  bool _finished = false;
  String _result = '';

  @override
  void initState() {
    super.initState();
    _allQuestions.shuffle(Random());
    _questions = _allQuestions.take(3).toList();
  }

  Future<void> _saveResult() async {
    await http.post(
      Uri.parse("http://plantcare.atwebpages.com/api/save_quiz.php"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "id_u": widget.user.id,
        "score": _score,
      }),
    );
  }

  void _nextQuestion() async {
    if (_selected == -1) return;

    if (_selected ==
        _questions[_current]['answerIndex']) {
      _score++;
    }

    if (_current < _questions.length - 1) {
      setState(() {
        _current++;
        _selected = -1;
        _checked = false;
      });
    } else {
      if (_score == 0) {
        _result = 'Poor';
      } else if (_score == 1) {
        _result = 'Fair';
      } else if (_score == 2) {
        _result = 'Good';
      } else {
        _result = 'Excellent';
      }

      await _saveResult();

      setState(() {
        _finished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Result')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Score: $_score / 3',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                _result,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      );
    }

    final q = _questions[_current];
    final options = q['options'] as List<String>;

    return Scaffold(
      appBar: AppBar(
        title: Text(
            'Quiz — ${widget.plant.name} (${_current + 1}/3)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              q['question'],
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),

            ...List.generate(options.length, (i) {
              Color color = Colors.black;
              if (_checked && _selected == i) {
                color = i == q['answerIndex']
                    ? Colors.green
                    : Colors.red;
              }

              return RadioListTile<int>(
                value: i,
                groupValue: _selected,
                title:
                Text(options[i], style: TextStyle(color: color)),
                onChanged: _checked
                    ? null
                    : (v) {
                  setState(() {
                    _selected = v!;
                    _checked = true;
                  });
                },
              );
            }),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _nextQuestion,
                child: Text(
                    _current == 2 ? 'Finish' : 'Next'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
