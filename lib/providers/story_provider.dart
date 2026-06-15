import 'package:flutter/material.dart';
import 'package:peblo_story_buddy/data/stories.dart';
//import 'package:shared_preferences/shared_preferences.dart';

class StoryProvider extends ChangeNotifier {
  bool isReading = false;
  bool showQuiz = false;
  bool isHappy = false;
  bool get isCompleted => currentStoryIndex >= stories.length;
  bool get isFinished => currentStoryIndex >= stories.length - 1;
  int score = 0;

  // Current story index (0, 1, 2...)
  int currentStoryIndex = 0;

  // Story number for UI
  int storyNumber = 1;

  void startReading() {
    isReading = true;
    showQuiz = false;
    isHappy = false;
    notifyListeners();
  }

  void finishReading() {
    isReading = false;
    showQuiz = true;
    notifyListeners();
  }

  void celebrate() {
    isHappy = true;
    score++;
    // saveProgress();
    notifyListeners();
    
  }

  String get badge {
  if (score >= 5) {
    return "🏆 Peblo Champion";
  } else if (score >= 3) {
    return "🥇 Story Master";
  } else if (score >= 1) {
    return "⭐ Rising Reader";
  }
  return "🌱 Beginner";
}
void nextStory(int totalStories) {
  currentStoryIndex++;

  if (currentStoryIndex < totalStories) {
    storyNumber = currentStoryIndex + 1;
    showQuiz = false;
    isHappy = false;
    
  }
  //saveProgress();
  notifyListeners();
}

  void resetGame() {
    isReading = false;
    showQuiz = false;
    isHappy = false;
    score = 0;
    currentStoryIndex = 0;
    storyNumber = 1;
    //saveProgress();
    notifyListeners();
  }
 // Future<void> saveProgress() async {
  //  final prefs = await SharedPreferences.getInstance();
  //  await prefs.setInt("score", score);
  //  await prefs.setInt("storyIndex", currentStoryIndex);
  //}

//  Future<void> loadProgress() async {
  //  final prefs = await SharedPreferences.getInstance();
  //  score = prefs.getInt("score") ?? 0;
  //  currentStoryIndex = prefs.getInt("storyIndex") ?? 0;
  //  storyNumber = currentStoryIndex + 1;
  //  notifyListeners();
}

  
