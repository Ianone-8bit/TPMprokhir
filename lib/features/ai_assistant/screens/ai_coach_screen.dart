import 'package:flutter/material.dart';
import '../services/ai_services.dart';
import '../../minigame/screens/minigame_screen.dart';

class AICoachScreen extends StatefulWidget {
  const AICoachScreen({super.key});

  @override
  State<AICoachScreen> createState() => _AICoachScreenState();
}

class _AICoachScreenState extends State<AICoachScreen> {
  final AIService _aiService = AIService();
  final TextEditingController _chatController = TextEditingController();
  final List<Map<String, String>> _messages = [
    {"sender": "ai", "text": "Halo! Saya AI Coach kamu. Ada yang ingin kamu diskusikan tentang habit kamu hari ini?"}
  ];

  void _sendMessage() {
    if (_chatController.text.isEmpty) return;
    String userText = _chatController.text;
    
    setState(() {
      _messages.add({"sender": "user", "text": userText});
      _chatController.clear();
      
      // Mockup respon LLM sederhana
   String aiResponse = "Saya mengerti. Cobalah untuk fokus pada satu hal kecil dulu. ${_aiService.getRecommendation('productivity')}";
      _messages.add({"sender": "ai", "text": aiResponse});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Coach"),
        actions: [
          IconButton(
            icon: const Icon(Icons.sports_esports),
            tooltip: "Mainkan Mini Game",
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const MinigameScreen()));
            },
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                bool isUser = _messages[index]["sender"] == "user";
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.teal : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      _messages[index]["text"]!,
                      style: TextStyle(color: isUser ? Colors.white : Colors.black87),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _chatController,
                    decoration: InputDecoration(
                      hintText: "Tanya saran kebiasaan...",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.teal),
                  onPressed: _sendMessage,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}