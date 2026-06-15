# 🌈 Peblo Story Buddy

## Overview
Peblo Story Buddy is a Flutter-based interactive storytelling application designed for children. It combines text-to-speech narration, a data-driven quiz engine, animations, sound effects, and gamification to create a fun learning experience.

## 🚀 Framework Chosen
- **Framework:** Flutter
- **Language:** Dart
- **State Management:** Provider

I chose Flutter because it enables cross-platform development with smooth UI performance, reusable widgets, and fast development.

---

## ✨ Features

- 📚 Text-to-Speech story narration using `flutter_tts`
- 🤖 Kid-friendly AI Buddy interface
- 🖼️ Story images with engaging UI
- ❓ Data-driven quiz generated from structured story data
- 🎉 Confetti celebration for correct answers
- 😊 Happy robot animation on success
- 🔊 Sound effects for correct, wrong, and celebration events
- 📊 Progress indicator and score tracking
- 🏆 Achievement badge system
- 🔄 Restart game functionality
- 📱 Responsive and lightweight design

---

## 🔄 Audio to Quiz Transition

When the user taps **"Read Me a Story"**, the application starts text-to-speech narration.

After the narration completes:
- The reading state ends.
- The quiz is revealed using a smooth transition (`AnimatedSwitcher`).
- The child can then answer the question interactively.

---

## 📦 Data-Driven Quiz

The quiz is rendered dynamically from story data instead of being hardcoded.

Each story contains:
- Title
- Story text
- Image
- Question
- Options
- Correct answer

The UI generates quiz buttons from the options list, so it can support different numbers of options without changing the rendering logic.

---

## 💾 Caching Approach

Currently, all stories and assets are bundled locally inside the application for fast loading and offline usage.

If remote audio or API-based narration were used in production, downloaded audio files could be cached locally to reduce network usage and improve performance.

---

## ⚠️ Audio Loading & Failure Handling

- The app shows a reading state while narration is in progress.
- Text-to-Speech calls are wrapped in `try/catch` blocks.
- If narration fails, the application exits the loading state gracefully and allows the user to try again instead of crashing.

---

## ⚡ Performance Considerations

To keep the app lightweight for mid-range Android devices:

- Provider is used for efficient state management.
- `AnimatedSwitcher` and `AnimatedContainer` provide smooth animations.
- Assets are stored locally.
- Widget rebuilds are minimized.
- Lightweight animations such as confetti are used only when required.

---

## 🤖 AI Usage & Judgment

AI assistance was used to:
- Improve UI ideas
- Refine Flutter widget structure
- Suggest animation enhancements
- Help organize project documentation

One AI suggestion that was intentionally modified was hardcoding quiz elements. Instead, a reusable data-driven approach was implemented so the quiz can adapt to different stories and option counts.

Several integration issues related to package configuration and audio handling were resolved through debugging and iterative improvements.

---

## 🛠️ Packages Used

- provider
- flutter_tts
- audioplayers
- confetti

---

## 📱 Demo Flow

1. Read Me a Story
2. Text-to-Speech narration
3. Quiz appears automatically
4. Wrong answer feedback
5. Correct answer celebration
6. Next story
7. Final score and badge screen

---

## 👩‍💻 Developer

**Anushka Bhandare**

Built as part of the **Peblo Flutter Developer Intern Challenge**.