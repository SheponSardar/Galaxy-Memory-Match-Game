import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const GalaxyMemoryApp());
}

class GalaxyMemoryApp extends StatelessWidget {
  const GalaxyMemoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Galaxy Memory Match",
      theme: ThemeData(useMaterial3: true),
      home: const GalaxyGamePage(),
    );
  }
}

class GalaxyGamePage extends StatefulWidget {
  const GalaxyGamePage({super.key});

  @override
  State<GalaxyGamePage> createState() => _GalaxyGamePageState();
}

class _GalaxyGamePageState extends State<GalaxyGamePage> {
  final List<String> symbols = ['🚀', '🪐', '🌙', '⭐', '☄️', '👽', '🌎', '🛰️'];

  late List<String> cards;
  late List<bool> flipped;
  late List<bool> matched;

  int? firstCard;
  int? secondCard;
  int moves = 0;
  int matches = 0;
  bool waiting = false;

  @override
  void initState() {
    super.initState();
    startNewGame();
  }

  void startNewGame() {
    cards = [...symbols, ...symbols];
    cards.shuffle(Random());

    flipped = List.generate(cards.length, (_) => false);
    matched = List.generate(cards.length, (_) => false);

    firstCard = null;
    secondCard = null;
    moves = 0;
    matches = 0;
    waiting = false;

    setState(() {});
  }

  void selectCard(int index) {
    if (waiting || flipped[index] || matched[index]) return;

    setState(() {
      flipped[index] = true;
    });

    if (firstCard == null) {
      firstCard = index;
    } else {
      secondCard = index;
      moves++;
      checkCards();
    }
  }

  void checkCards() {
    if (cards[firstCard!] == cards[secondCard!]) {
      setState(() {
        matched[firstCard!] = true;
        matched[secondCard!] = true;
        matches++;
      });

      firstCard = null;
      secondCard = null;

      if (matches == symbols.length) {
        Future.delayed(const Duration(milliseconds: 500), showWinBox);
      }
    } else {
      waiting = true;

      Timer(const Duration(milliseconds: 900), () {
        setState(() {
          flipped[firstCard!] = false;
          flipped[secondCard!] = false;
          firstCard = null;
          secondCard = null;
          waiting = false;
        });
      });
    }
  }

  void showWinBox() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xff1b103f),
        title: const Text(
          "Mission Complete!",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Text(
          "You matched all galaxy cards in $moves moves.",
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              startNewGame();
            },
            child: const Text(
              "Play Again",
              style: TextStyle(color: Colors.amber),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    int columns = width < 600 ? 4 : 4;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff11002e),
              Color(0xff3b0066),
              Color(0xff001d4a),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 18),

              const Text(
                "Galaxy Memory Match",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "Match the space objects and complete your mission",
                style: TextStyle(color: Colors.white70, fontSize: 15),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  statusCard("Moves", moves.toString(), Icons.touch_app),
                  statusCard("Matches", "$matches/8", Icons.star),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: GridView.builder(
                    itemCount: cards.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      bool show = flipped[index] || matched[index];

                      return GestureDetector(
                        onTap: () => selectCard(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: show
                                  ? [
                                Colors.white,
                                Colors.amber.shade100,
                              ]
                                  : [
                                Colors.pinkAccent,
                                Colors.deepPurpleAccent,
                                Colors.blueAccent,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: show ? Colors.amber : Colors.white30,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: show
                                    ? Colors.amber.withOpacity(0.6)
                                    : Colors.purpleAccent.withOpacity(0.5),
                                blurRadius: 12,
                                spreadRadius: 1,
                              )
                            ],
                          ),
                          child: Center(
                            child: Text(
                              show ? cards[index] : "🌌",
                              style: const TextStyle(fontSize: 38),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: ElevatedButton.icon(
                  onPressed: startNewGame,
                  icon: const Icon(Icons.rocket_launch),
                  label: const Text("Restart Mission"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 14,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget statusCard(String title, String value, IconData icon) {
    return Container(
      width: 145,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white30),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.amber, size: 28),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}