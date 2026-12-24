
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Flashcard {
  String question;
  String answer;

  Flashcard({required this.question, required this.answer});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcard Quiz',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const FlashcardHome(),
    );
  }
}

class FlashcardHome extends StatefulWidget {
  const FlashcardHome({super.key});

  @override
  State<FlashcardHome> createState() => _FlashcardHomeState();
}

class _FlashcardHomeState extends State<FlashcardHome> {
  final List<Flashcard> cards = [
    Flashcard(
      question: 'What is Flutter?',
      answer: 'Flutter is a UI framework by Google used to build apps.',
    ),
    Flashcard(
      question: 'What is Dart?',
      answer: 'Dart is the programming language used by Flutter.',
    ),
    Flashcard(
      question: 'What is a Widget?',
      answer: 'A widget is a building block of a Flutter user interface.',
    ),
    Flashcard(
      question: 'What is MaterialApp?',
      answer: 'MaterialApp provides the basic structure of a Material Design app.',
    ),
    Flashcard(
      question: 'What is Hot Reload?',
      answer: 'Hot Reload updates app changes without restarting the whole app.',
    ),
  ];

  int currentIndex = 0;
  bool showAnswer = false;

  void nextCard() {
    if (currentIndex < cards.length - 1) {
      setState(() {
        currentIndex++;
        showAnswer = false;
      });
    }
  }

  void previousCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        showAnswer = false;
      });
    }
  }

  void addCard() {
    final questionController = TextEditingController();
    final answerController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Flashcard'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: 'Question',
              ),
            ),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(
                labelText: 'Answer',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (questionController.text.trim().isNotEmpty &&
                  answerController.text.trim().isNotEmpty) {
                setState(() {
                  cards.add(Flashcard(
                    question: questionController.text.trim(),
                    answer: answerController.text.trim(),
                  ));
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void editCard() {
    final questionController =
        TextEditingController(text: cards[currentIndex].question);
    final answerController =
        TextEditingController(text: cards[currentIndex].answer);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Flashcard'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: 'Question',
              ),
            ),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(
                labelText: 'Answer',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (questionController.text.trim().isNotEmpty &&
                  answerController.text.trim().isNotEmpty) {
                setState(() {
                  cards[currentIndex].question =
                      questionController.text.trim();
                  cards[currentIndex].answer =
                      answerController.text.trim();
                  showAnswer = false;
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void deleteCard() {
    setState(() {
      cards.removeAt(currentIndex);
      if (currentIndex >= cards.length && currentIndex > 0) {
        currentIndex--;
      }
      showAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (cards.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Flashcard Quiz')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('No flashcards available'),
              ElevatedButton(
                onPressed: addCard,
                child: const Text('Add Flashcard'),
              ),
            ],
          ),
        ),
      );
    }

    final card = cards[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcard Quiz'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'LEARN SOMETHING NEW',
              style: TextStyle(
                letterSpacing: 2,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Card ${currentIndex + 1} of ${cards.length}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 15),
            LinearProgressIndicator(
              value: (currentIndex + 1) / cards.length,
              color: Colors.deepPurple,
              backgroundColor: Colors.deepPurple.shade100,
              minHeight: 7,
            ),
            const SizedBox(height: 30),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF673AB7),
                      Color(0xFFB39DDB),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.quiz,
                      size: 55,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 25),
                    Text(
                      showAnswer ? 'ANSWER' : 'QUESTION',
                      style: const TextStyle(
                        color: Colors.white70,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      showAnswer ? card.answer : card.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'FLASHCARD QUIZ',
                      style: TextStyle(
                        color: Colors.white70,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    showAnswer = !showAnswer;
                  });
                },
                icon: Icon(
                  showAnswer ? Icons.visibility_off : Icons.visibility,
                ),
                label: Text(showAnswer ? 'Hide Answer' : 'Show Answer'),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed:
                        currentIndex > 0 ? previousCard : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: currentIndex < cards.length - 1
                        ? nextCard
                        : null,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Next'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: editCard,
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                ),
                TextButton.icon(
                  onPressed: deleteCard,
                  icon: const Icon(Icons.delete),
                  label: const Text('Delete'),
                ),
                TextButton.icon(
                  onPressed: addCard,
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
