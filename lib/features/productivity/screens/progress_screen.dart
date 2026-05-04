import 'package:flutter/material.dart';
import '../services/conversion_helper.dart';
import '../services/sensor_service.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final SensorService _sensorService = SensorService();
  bool _isFocusMode = false;
  int _activityScore = 0;

  @override
  void initState() {
    super.initState();
    // Nyalakan sensor saat halaman dibuka
    _sensorService.startFocusDetection((isFacedDown) {
      if (isFacedDown && !_isFocusMode) {
        setState(() => _isFocusMode = true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Focus Mode Aktif! Jangan main HP.")),
        );
      }
    });

    _sensorService.startActivityDetection(() {
      setState(() => _activityScore++);
    });
  }

  @override
  void dispose() {
    _sensorService.dispose(); // Matikan sensor saat pindah tab
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final times = ConversionHelper.getGlobalTimes();

    return Scaffold(
      appBar: AppBar(title: const Text("Productivity & Progress")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- SENSOR DASHBOARD ---
            Card(
              color: _isFocusMode ? Colors.teal.shade100 : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text("Focus & Activity Tracker", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Icon(
                      _isFocusMode ? Icons.do_not_disturb_on : Icons.screen_lock_rotation,
                      size: 50,
                      color: _isFocusMode ? Colors.teal : Colors.grey,
                    ),
                    Text(_isFocusMode ? "Focus Mode ON" : "Telungkupkan HP untuk Fokus"),
                    const Divider(),
                    Text("Activity Score: $_activityScore", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text("Bawa HP berjalan untuk menambah skor"),
                    if (_isFocusMode)
                      TextButton(
                        onPressed: () => setState(() => _isFocusMode = false),
                        child: const Text("Matikan Focus Mode"),
                      )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // --- TRAVEL PLANNER / CONVERSION ---
            const Text("Travel Planner (Global Time)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Card(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: times.length,
                itemBuilder: (context, index) {
                  String key = times.keys.elementAt(index);
                  return ListTile(
                    leading: const Icon(Icons.access_time),
                    title: Text(key),
                    trailing: Text(times[key]!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  );
                },
              ),
            ),
            
            const SizedBox(height: 20),
            
            // --- CURRENCY CARD ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Currency Quick Check (100,000 IDR)", style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text("USD: \$${ConversionHelper.convertIDRto(100000, 'USD').toStringAsFixed(2)}"),
                    Text("EUR: €${ConversionHelper.convertIDRto(100000, 'EUR').toStringAsFixed(2)}"),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}