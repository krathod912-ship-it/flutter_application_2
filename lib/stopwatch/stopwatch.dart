import 'package:flutter/material.dart';
import 'dart:async';

class StopwatchExample extends StatefulWidget {
  const StopwatchExample({super.key});

  @override
  State<StopwatchExample> createState() => _StopwatchExampleState();
}

class _StopwatchExampleState extends State<StopwatchExample> {
  int seconds = 0;
  late Timer timer;
  bool isRunning = false;

@override
void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), _onTick); 
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  void _onTick(Timer timer) {
    setState(() {
      if (isRunning){
      seconds++;
      }
    });
  }

  void _startTimer() {
    setState(() {
      seconds=0;
      isRunning = true;
    });
  }

  void _stopTimer() {
    setState(() {
      isRunning = false;
    });
  }

  String _secondToText() => seconds == 1 ? '1 second' : '$seconds seconds';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stopwatch Example"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              _secondToText(),
              style: const TextStyle(fontSize: 30),
            ),
          ),
          const SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            ElevatedButton(
              onPressed: _startTimer,
              style:ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Colors.green),
                foregroundColor: WidgetStateProperty.all(Colors.white),
              ),
              child: const Text('Start'),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              onPressed: _stopTimer,
              style:ButtonStyle(
                backgroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 223, 55, 49)),
                foregroundColor: WidgetStateProperty.all(Colors.white),
              ),
              child: const Text('Stop'),
              
            ),
          ]),
        ],
      )
    );
  }
}