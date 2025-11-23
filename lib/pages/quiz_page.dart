import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // List of questions (like in Week 8)
  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'How often should you water a cactus?',
      'options': [
        'Every day',
        'Once per week',
        'Every 2–3 days',
        'Never',
      ],
      'answerIndex': 1,
    },
    {
      'question': 'Which plant needs full sunlight?',
      'options': [
        'Fern',
        'Cactus',
        'Sunflower',
        'Moss',
      ],
      'answerIndex': 2,
    },
    {
      'question': 'What is a good temperature for indoor plants?',
      'options': [
        '0–5°C',
        '18–25°C',
        '35–45°C',
        'Any temperature',
      ],
      'answerIndex': 1,
    },
  ];

  // selected index for each question (-1 means no answer chosen yet)
  late List<int> _selectedIndices;

  bool _checked = false; // did we press "Check answers"?
  int _score = 0;
  String _resultText = "";

  @override
  void initState() {
    super.initState();
    _selectedIndices = List<int>.filled(_questions.length, -1);
  }

  void _checkAnswers() {
    int score = 0;

    for (int i = 0; i < _questions.length; i++) {
      int correctIndex = _questions[i]['answerIndex'] as int;
      if (_selectedIndices[i] == correctIndex) {
        score++;
      }
    }

    String result;
    if (score <= 1) {
      result = 'Poor';
    } else if (score == 2) {
      result = 'Great';
    } else {
      result = 'Excellent';
    }

    setState(() {
      _score = score;
      _resultText = result;
      _checked = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Quiz'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // List of all questions (scrollable)
            Expanded(
              child: ListView.builder(
                itemCount: _questions.length,
                itemBuilder: (context, questionIndex) {
                  final question = _questions[questionIndex];
                  final List<String> options =
                  question['options'] as List<String>;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Question ${questionIndex + 1}:',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        question['question'] as String,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),

                      // options for this question
                      Column(
                        children: List.generate(options.length, (optionIndex) {
                          Color textColor = Colors.black;

                          if (_checked &&
                              _selectedIndices[questionIndex] == optionIndex) {
                            int correctIndex =
                            question['answerIndex'] as int;
                            if (optionIndex == correctIndex) {
                              textColor = Colors.green;
                            } else {
                              textColor = Colors.red;
                            }
                          }

                          return RadioListTile<int>(
                            value: optionIndex,
                            groupValue: _selectedIndices[questionIndex],
                            title: Text(
                              options[optionIndex],
                              style: TextStyle(color: textColor),
                            ),
                            onChanged: (value) {
                              setState(() {
                                _selectedIndices[questionIndex] = value!;
                                // when changing answer after checking,
                                // we remove old result
                                _checked = false;
                              });
                            },
                          );
                        }),
                      ),

                      const SizedBox(height: 12),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // button: Check answers
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _checkAnswers,
                child: const Text('Check answers'),
              ),
            ),

            const SizedBox(height: 8),

            // result text (score + level) after checking
            if (_checked)
              Text(
                'Score: $_score / ${_questions.length} — $_resultText',
                style: Theme.of(context).textTheme.titleMedium,
              ),
          ],
        ),
      ),
    );
  }
}
