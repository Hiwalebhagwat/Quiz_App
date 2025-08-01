import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: QuizApp());
  }
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State createState() => _QuizAppState();
}

class _QuizAppState extends State {
  List<Map> allQuestions = [
    {
      'question': "What is the capital of France?",
      'options': ['Paris', 'London', 'Berlin', 'Moscow'],
      'correctAnswer': 0,
    },
    {
      'question': "What is the capital of India?",
      'options': ['Chandigarh', 'Mumbai', 'Delhi', 'Kolkata'],
      'correctAnswer': 2,
    },
    {
      'question': "Financial capital of India is?",
      'options': ['Delhi', 'Chennai', 'Hyderabad', 'Mumbai'],
      'correctAnswer': 3,
    },
    {
      'question': "Where is Red Fort located?",
      'options': ['Pune', 'Delhi', 'Bangalore', 'Kolkata'],
      'correctAnswer': 1,
    },
    {
      'question': "Largest ocean on Earth is?",
      'options': ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
      'correctAnswer': 3,
    },
  ];

  int currentQuestionIndex = 0;
  int selectedAnswerIndex = -1;
  int correctAnswers = 0;
  bool isQuestionPage = true;

  WidgetStateProperty<Color?> checkAnswer(int answerIndex) {
    if (selectedAnswerIndex != -1) {
      if (answerIndex == allQuestions[currentQuestionIndex]['correctAnswer']) {
        return WidgetStateProperty.all(Colors.green);
      } else if (selectedAnswerIndex == answerIndex) {
        return WidgetStateProperty.all(Colors.red);
      } else {
        return WidgetStateProperty.all(null);
      }
    } else {
      return WidgetStateProperty.all(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return quizAppPage();
  }

  Scaffold quizAppPage() {
    if (isQuestionPage) {
      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            "QuizApp",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: Colors.orange),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  "Question: ${currentQuestionIndex + 1}/${allQuestions.length}",
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                allQuestions[currentQuestionIndex]['question'],
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, color: Colors.purple, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 30),
              ...List.generate(4, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ButtonStyle(backgroundColor: checkAnswer(index)),
                      onPressed: () {
                        if (selectedAnswerIndex == -1) {
                          setState(() {
                            selectedAnswerIndex = index;
                          });
                        }
                      },
                      child: Text(
                        allQuestions[currentQuestionIndex]['options'][index],
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (selectedAnswerIndex != -1) {
              int correctIndex = allQuestions[currentQuestionIndex]['correctAnswer'];
              if (selectedAnswerIndex == correctIndex) {
                correctAnswers++;
              }

              if (currentQuestionIndex < allQuestions.length - 1) {
                currentQuestionIndex++;
                selectedAnswerIndex = -1;
              } else {
                isQuestionPage = false;
              }
              setState(() {});
            }
          },
          backgroundColor: Colors.blue,
          child: const Text(
            "Next",
            style: TextStyle(fontSize: 15, color: Colors.orange),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          centerTitle: true,
          title: const Text("Result Screen", style: TextStyle(fontSize: 30)),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    Image.network(
                      "https://img.favpng.com/5/9/3/trophy-stock-illustration-award-clip-art-png-favpng-2PFPJzsLwW24TXw9w7x6i5RHN.jpg",
                      width: 300,
                      height: 300,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "🎉 Congratulations!",
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Total Score: $correctAnswers / ${allQuestions.length}",
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Colors.blue),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
