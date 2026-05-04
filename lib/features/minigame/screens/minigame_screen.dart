import 'package:flutter/material.dart';

class MinigameScreen extends StatefulWidget {
  const MinigameScreen({super.key});

  @override
  State<MinigameScreen> createState() => _MinigameScreenState();
}

class _MinigameScreenState extends State<MinigameScreen> {
  int _score = 0;
  double _shieldPower = 0.2;

  void _tapShield() {
    setState(() {
      _score += 5;
      _shieldPower += 0.05;
      if (_shieldPower > 1.0) _shieldPower = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Consistency Shield")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Jaga Shield-mu agar tidak habis!", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Text('Score: $_score', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: LinearProgressIndicator(
                value: _shieldPower, 
                minHeight: 20,
                color: _shieldPower > 0.5 ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 50),
            GestureDetector(
              onTap: _tapShield,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                width: 150 + (_shieldPower * 50), 
                height: 150 + (_shieldPower * 50),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(_shieldPower), 
                      blurRadius: 30 * _shieldPower,
                      spreadRadius: 10 * _shieldPower
                    )
                  ]
                ),
                child: const Center(
                  child: Text("TAP!", style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold))
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}