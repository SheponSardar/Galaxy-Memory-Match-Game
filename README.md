# Galaxy Memory Match Game

## CS5450 Mobile Programming
### Exercise 2 – Flutter Memory Matching Game

---

## Student Information

- **Student Name:** Randy Sampene
- **Course:** CS5450 Mobile Programming
- **Instructor:** Dr. Sabah Mohammed
- **University:** Lakehead University

---

# Project Overview

Galaxy Memory Match is a colorful Flutter memory game with a creative galaxy and space theme. Players match pairs of cards including rockets, planets, stars, aliens, satellites, and moons.

The application was developed using Flutter and Dart in Android Studio. The game demonstrates responsive UI design, animations, game logic, and user interaction.

---

# Features

- Galaxy Theme UI
- Responsive Design
- Animated Memory Cards
- Match Counter
- Move Counter
- Restart Game Button
- Winning Popup Dialog
- Random Card Shuffle
- Works on Android Emulator
- Works on Android Phone
- Smooth User Experience
- Responsive Layout for Multiple Screen Sizes

---

# Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | UI Framework |
| Dart | Programming Language |
| Android Studio | IDE |
| Material Design | User Interface |

---

# Project Structure

```text
memory_match_game/
│
├── android/
├── ios/
├── lib/
│   └── main.dart
│
├── web/
├── windows/
├── linux/
├── macos/
│
├── pubspec.yaml
├── README.md
└── README.pdf
```

---

# How to Configure the Project

## Step 1: Install Flutter

Download Flutter SDK from:

https://flutter.dev

Check Flutter installation:

```bash
flutter doctor
```

---

## Step 2: Install Android Studio

Download Android Studio from:

https://developer.android.com/studio

Install:
- Android SDK
- Flutter Plugin
- Dart Plugin

---

## Step 3: Create Flutter Project

Open terminal and run:

```bash
flutter create memory_match_game
```

Open the project in Android Studio.

---

## Step 4: Replace main.dart

Go to:

```text
lib/main.dart
```

Delete the existing code and paste the provided Galaxy Memory Match game code.

---

## Step 5: Get Dependencies

Run:

```bash
flutter pub get
```

---

# Run Flow

## Step 1: Open Project

Open Android Studio and select:

```text
File → Open → memory_match_game
```

---

## Step 2: Get Packages

Open terminal inside Android Studio and run:

```bash
flutter pub get
```

---

## Step 3: Select Device

Choose one device:

- Android Emulator
- Real Android Phone
- Chrome Browser

---

## Step 4: Run the App

Click the green Run button in Android Studio.

Or run:

```bash
flutter run
```

For Chrome web:

```bash
flutter run -d chrome
```

---

## Step 5: Play the Game

1. The app opens with a galaxy background.
2. The player taps one card.
3. The card flips and shows a space emoji.
4. The player taps a second card.
5. If both cards match, they stay open.
6. If they do not match, they flip back.
7. The move counter increases after every pair selection.
8. The match counter increases after every correct match.
9. When all cards are matched, a winning message appears.
10. The player can press Restart Mission to play again.

---

# Application Flow

```text
Start App
   ↓
Cards Shuffle Randomly
   ↓
Player Selects First Card
   ↓
Player Selects Second Card
   ↓
Check Match
   ↓
If Match → Keep Cards Open
   ↓
If Not Match → Flip Cards Back
   ↓
All Pairs Matched?
   ↓
Yes → Show Winning Dialog
   ↓
Restart Game
```

---

# Game Logic

1. The game starts with shuffled cards.
2. Each card has a matching pair.
3. The player taps two cards.
4. If the cards match:
    - The cards stay visible.
5. If the cards do not match:
    - They flip back after a short delay.
6. The game continues until all pairs are matched.
7. A winning popup message is displayed at the end.

---

# UI Design Description

The app uses:
- Purple Galaxy Gradient Background
- Animated Cards
- Neon Colors
- Rounded Corners
- Space Emojis
- Modern Material Design
- Responsive Layout

---

# Screenshots

Add screenshots here from your emulator or Android phone.

Example:

## Home Screen

(Add Screenshot Here)

## Game Screen

(Add Screenshot Here)

## Winning Dialog

(Add Screenshot Here)

---

# How to Take Screenshots

## Android Emulator

Use:

```text
Device Manager → Screenshot
```

## Real Device

Press:

```text
Power Button + Volume Down
```

---

# GitHub Upload Instructions

## Step 1: Create GitHub Account

https://github.com

---

## Step 2: Create Repository

Example repository name:

```text
Galaxy-Memory-Match-Game
```

---

## Step 3: Upload Project

Open terminal:

```bash
git init
git add .
git commit -m "Initial Commit"
git branch -M main
git remote add origin YOUR_GITHUB_REPOSITORY_LINK
git push -u origin main
```

---

# Build APK

Generate APK:

```bash
flutter build apk
```

APK location:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

# Submission Instructions

Submit the following files:

- Full Android Studio Project
- All Dart Files
- README.pdf
- Screenshots
- ZIP File
- GitHub Repository Link

Upload everything to D2L.

---

# Conclusion

This project demonstrates Flutter mobile application development skills including:

- Responsive UI Design
- Game Logic
- Animation
- State Management
- Android Deployment
- Flutter Widget Design

The application successfully fulfills all requirements of Exercise 2 for CS5450 Mobile Programming.