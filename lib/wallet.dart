import 'package:flutter/material.dart';
import '../home_screen.dart';

class Wallet extends StatelessWidget {
  const Wallet({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Driver Health Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  String? selectedAnswer;
  bool answerSubmitted = false;
  int score = 0;
  bool quizCompleted = false;

  final List<Map<String, dynamic>> questions = [
    {
      'question': '17 hours without sleep is equivalent to 0.5g of alcohol in the blood',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'YES',
      'explanation': 'Sleep deprivation impairs driving similar to alcohol',
      'image': 'assets/images/chimie.jpg',
    },
    {
      'question': 'Microsleep episodes last 4-5 seconds on average',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'YES',
      'explanation': 'Brief sleep episodes are extremely dangerous while driving',
      'image': 'assets/images/microsleep.jpg',
    },
    {
      'question': 'Driving at night is more dangerous than daytime driving',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'YES',
      'explanation': 'Visibility is reduced and fatigue increases at night',
      'image': 'assets/images/night_driving.jpg',
    },
    {
      'question': 'Caffeine can fully compensate for sleep deprivation',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'NO',
      'explanation': 'Caffeine only temporarily masks fatigue symptoms',
      'image': 'assets/images/coffee.jpg',
    },
    {
      'question': 'Opening windows is an effective way to stay awake',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'NO',
      'explanation': 'This only works briefly; proper rest is needed',
      'image': 'assets/images/window.jpg',
    },
    {
      'question': 'Young drivers are at higher risk for fatigue-related crashes',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'YES',
      'explanation': 'Young drivers often underestimate fatigue dangers',
      'image': 'assets/images/young_driver.jpg',
    },
    {
      'question': 'A 15-20 minute nap can restore alertness',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'YES',
      'explanation': 'Short naps are scientifically proven to help',
      'image': 'assets/images/nap.jpg',
    },
    {
      'question': 'Turning up the radio helps fight fatigue',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'NO',
      'explanation': 'This only masks symptoms temporarily',
      'image': 'assets/images/radio.jpg',
    },
    {
      'question': 'Commercial drivers are required to take rest breaks',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'YES',
      'explanation': 'FMCSA mandates 30-minute breaks every 8 hours',
      'image': 'assets/images/truck.jpg',
    },
    {
      'question': 'Fatigue affects reaction time more than alcohol',
      'answers': ['YES', 'NO'],
      'correctAnswer': 'YES',
      'explanation': 'Extreme fatigue can be worse than drunk driving',
      'image': 'assets/images/reaction.jpg',
    },
  ];

  void handleAnswerSelection(String answer) {
    if (!answerSubmitted) {
      setState(() {
        selectedAnswer = answer;
        answerSubmitted = true;
        if (answer == questions[currentQuestionIndex]['correctAnswer']) {
          score++;
        }
      });

      Future.delayed(const Duration(seconds: 2), () {
        if (currentQuestionIndex < questions.length - 1) {
          goToNextQuestion();
        } else {
          setState(() {
            quizCompleted = true;
          });
          _showResultsDialog();
        }
      });
    }
  }

  void goToNextQuestion() {
    setState(() {
      currentQuestionIndex++;
      selectedAnswer = null;
      answerSubmitted = false;
    });
  }

  void _showResultsDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 10,
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.3), blurRadius: 10, spreadRadius: 3)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.emoji_events, size: 60, color: Colors.amber),
                const SizedBox(height: 15),
                const Text('QUIZ COMPLETED!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade300, width: 2),
                  ),
                  child: Column(
                    children: [
                      const Text('YOUR SCORE', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text('$score/${questions.length}', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  score >= 8 ? '🏆 Perfect! You\'re a Safe Driving Pro!' : score >= 5 ? '👍 Good Job! Almost There!' : '📚 Keep Practicing!',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade800,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    elevation: 5,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                  },
                  child: const Text('EXIT QUIZ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (quizCompleted) return Container();

    final currentQuestion = questions[currentQuestionIndex];

    return Scaffold(
      body: SingleChildScrollView(  // Wrap the whole content in a scrollable widget
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 40),
                    const SizedBox(height: 20),
                    AppBar(
                      title: Text('Q${currentQuestionIndex + 1}/${questions.length}'),
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                    ),
                    Card(
                      elevation: 5,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Text(
                              currentQuestion['question'],
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            if (currentQuestion['image'] != null)
                              Container(
                                height: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  image: DecorationImage(
                                    image: AssetImage(currentQuestion['image']),
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            if (answerSubmitted)
                              Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: Text(
                                  currentQuestion['explanation'],
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: selectedAnswer == currentQuestion['correctAnswer']
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ...currentQuestion['answers'].map<Widget>((answer) {
                      bool isCorrect = answer == currentQuestion['correctAnswer'];
                      bool isSelected = answer == selectedAnswer;

                      Color color = Colors.white;
                      Color textColor = Colors.blue;
                      if (answerSubmitted) {
                        color = isCorrect ? Colors.green : (isSelected ? Colors.red : Colors.white);
                        textColor = (isCorrect || isSelected) ? Colors.white : Colors.blue;
                      }

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical:8),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: color,
                            foregroundColor: textColor,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          onPressed: () => handleAnswerSelection(answer),
                          child: Text(answer, style: const TextStyle(fontSize: 18)),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            Positioned(
              top: -30,
              left: -30,
              child: Image.asset(
                'assets/images/blanc.png',
                width: 160,
                height: 160,
              ),
            ),
          ],
        ),
      ),
    );
  }
}