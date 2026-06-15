import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

import '../data/stories.dart';
import '../providers/story_provider.dart';
import '../services/tts_service.dart';
import '../services/sound_service.dart';
import '../widgets/fancy_button.dart';
import '../widgets/quiz_card.dart';
import '../widgets/robot_widget.dart';
import '../widgets/story_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TtsService tts = TtsService();
  late ConfettiController _confettiController;
  bool _finalSoundPlayed = false;

  @override
  void initState() {
    super.initState();
    

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> readStory() async {
    final provider =
        Provider.of<StoryProvider>(context, listen: false);

    final currentStory =
        stories[provider.currentStoryIndex];

    provider.startReading();

      try {
          await tts.speak(currentStory["story"]);
          await Future.delayed(const Duration(seconds: 3));
          provider.finishReading();
        } catch (e) {
          provider.finishReading();

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("⚠️ Unable to read the story. Please try again."),
            ),
          );
        }
  }

  Future<void> checkAnswer(String option) async {
    print("Selected option: $option");
    final provider =
        Provider.of<StoryProvider>(context, listen: false);

    final currentStory =
        stories[provider.currentStoryIndex];

    if (option == currentStory["answer"]) {
      
      provider.celebrate();
      try {
    await SoundService.playCorrect();
  } catch (e) {
    print("Sound Error: $e");
  }
      
      _confettiController.play();

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text("🎉 Great Job!"),
          content: const Text(
            "Correct Answer!",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                provider.nextStory(stories.length);
              },
              child: const Text("Next Story"),
            ),
          ],
        ),
      );
    } else {
       try {
    await SoundService.playWrong();
  } catch (e) {
    print("Sound Error: $e");
  }
      
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("❌ Wrong Answer! Try Again."),
            duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoryProvider>(context);


    if (provider.currentStoryIndex >= stories.length) {
      if (!_finalSoundPlayed) {
    _finalSoundPlayed = true;
     _confettiController.play(); 
    SoundService.playCelebration();
    }
  return Scaffold(
    body: Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFCDEBFF),
            Color(0xFFF7E8FF),
            Color(0xFFFFF8D6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "🏆 Congratulations!",
                
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
            const Text(
              "🎉 You are an amazing reader! 🎉",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
              const SizedBox(height: 20),
              Text(
                "You completed all ${stories.length} stories!",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              Text(
                "⭐ Final Score: ${provider.score}",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Restart Game?"),
      content: const Text(
        "Are you sure you want to restart? Your progress will be lost.",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Restart"),
        ),
      ],
    ),
  );

  if (result == true) {
    _finalSoundPlayed = false;
    provider.resetGame();
  }
},
                icon: const Icon(Icons.refresh),
                label: const Text("Play Again"),
              ),
              const SizedBox(height: 15),

                  Text(
                    provider.badge,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Amazing job! Keep reading and learning! 🚀",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18),
                  ),
            ],
          ),
        ),
      ),
    ),
  );
}

    
 final currentStory = stories[provider.currentStoryIndex];
    
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFCDEBFF),
                  Color(0xFFF7E8FF),
                  Color(0xFFFFF8D6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    const Text(
                      "🌈 Peblo Story Buddy",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Read • Listen • Learn • Play",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    "📚 ${provider.currentStoryIndex + 1}/${stories.length}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "⭐ ${provider.score}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "🎯 ${(((provider.currentStoryIndex + 1) / stories.length) * 100).toInt()}%",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ) 
                      ),
                    ),

                    const SizedBox(height: 20),

                    LinearProgressIndicator(
                      value: (provider.currentStoryIndex + 1) / stories.length,
                      minHeight: 8,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    const SizedBox(height: 10),

                    Text(
                      "Progress: ${provider.currentStoryIndex + 1}/${stories.length}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 25),
                    
                    RobotWidget(
                      isHappy: provider.isHappy,
                    ),

                    const SizedBox(height: 25),
                    FancyButton(
                      onPressed: provider.currentStoryIndex >= stories.length
                          ? null
                          : provider.isReading
                              ? null
                              : readStory,
                      text: provider.isReading
                          ? "📖 Reading..."
                          : "📚 Read Me a Story",
                    ),

                    const SizedBox(height: 25),

                    Text(
                      currentStory["title"],
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),
                    AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            currentStory["image"],
                            height: provider.isReading ? 240 : 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                    const SizedBox(height: 12),

                    const Text(
                      "✨ Listen carefully and answer the quiz!",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 20),
                    StoryCard(
                      story: currentStory["story"],
                    ),

                    const SizedBox(height: 30),
                    
                    AnimatedSwitcher(
                      duration:
                          const Duration(
                              milliseconds: 500),
                      child: provider.showQuiz
                          ? QuizCard(
                              key: ValueKey(
                                  provider.storyNumber),
                              question: currentStory[
                                  "question"],
                              options:
                                  List<String>.from(
                                currentStory[
                                    "options"],
                              ),
                              onSelect:
                                  checkAnswer,
                            )
                          : const SizedBox.shrink(),
                    ),

                    const SizedBox(height: 30),
                    Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.amberAccent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            provider.badge,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                    ElevatedButton.icon(
                            onPressed: () async {
                                final result = await showDialog<bool>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text("Restart Game?"),
                                    content: const Text(
                                      "Are you sure you want to restart? Your progress will be lost.",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context, false),
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () => Navigator.pop(context, true),
                                        child: const Text("Restart"),
                                      ),
                                    ],
                                  ),
                                );

                                if (result == true) {
                                  _finalSoundPlayed = false;
                                  provider.resetGame();
                                }
                              },
                            icon: const Icon(Icons.refresh),
                            label: const Text("Restart Game"),
                          ),

                          const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController:
                  _confettiController,
              blastDirectionality:
                  BlastDirectionality.explosive,
              shouldLoop: false,
            ),
          ),
        ],
      ),
    );
  }
}