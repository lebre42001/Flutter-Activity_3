import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/*
=====================================================
LABORATORY ACTIVITY 3
Subject: Application Development and Emerging Trends
Title: Widgets and Application Structure
=====================================================

1) What is a Widget?
   - A widget is the basic building block of a Flutter UI.
   - Everything in Flutter is a widget (Text, Button, Layout, AppBar, etc.).

2) What does the build() method do?
   - The build() method describes how the UI should appear.
   - It returns a widget tree that Flutter renders.
   - It runs whenever setState() is called.

3) Difference between StatelessWidget and StatefulWidget:
   - StatelessWidget:
       * UI does NOT change.
       * No mutable state.
       * Example: Static screen.
   - StatefulWidget:
       * UI CAN change over time.
       * Has mutable state.
       * Example: Counter app.
*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,

      // Switch pages if needed:
      // home: GuidedActivityPage(), // For stateless demo
      home: CounterPage(), // Counter with increment & decrement
    );
  }
}

//////////////////////////////////////////////////////
/// GUIDED ACTIVITY (StatelessWidget Example)
//////////////////////////////////////////////////////

class GuidedActivityPage extends StatelessWidget {
  const GuidedActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Activity 3 Widgets"),
      ),
      body: Container(
        color: Colors.blue.shade50,
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Welcome to Flutter",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text("This is a Stateless Widget"),
            ],
          ),
        ),
      ),
    );
  }
}


/// TASK: COUNTER APP (StatefulWidget)


class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  void incrementCounter() {
    setState(() {
      counter++;
    });
  }

  void decrementCounter() {
    setState(() {
      if (counter > 0) {
        counter--;
      }
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Counter Value: $counter", //display the counter value:
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: incrementCounter, //button para sa increment
                  child: const Text("Increment"),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: decrementCounter, //button para sa decrement
                  child: const Text("Decrement"),
                ),
              ],
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: resetCounter, //button para sa reset
              child: const Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}
