import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:audioplayers/audioplayers.dart';
import '../services/api_service.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  final box = GetStorage();
  final AudioPlayer _audioPlayer = AudioPlayer(); // 🎧 gestion du son

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  void loadMessages() {
    final saved = box.read<List>('chat_history');
    if (saved != null) {
      setState(() {
        _messages.addAll(saved.map((e) => Map<String, String>.from(e)).toList());
      });
    }
  }

  void saveMessages() => box.write('chat_history', _messages);

  Future<void> playSound(String assetPath) async {
    try {
      await _audioPlayer.play(AssetSource(assetPath));
    } catch (e) {
      debugPrint("Erreur audio: $e");
    }
  }

  Future<void> sendMessage() async {
    final msg = _controller.text.trim();
    if (msg.isEmpty) return;

    setState(() {
      _messages.add({"role": "user", "content": msg});
      _controller.clear();
      saveMessages();
    });

    await playSound("sounds/pop.mp3"); // 🔊 son d’envoi

    final reply = await ApiService.sendMessage(msg);

    setState(() {
      _messages.add({"role": "assistant", "content": reply});
      saveMessages();
    });

    await playSound("sounds/pop.mp3"); // 🔊 son de réponse
  }

  void clearHistory() {
    box.remove('chat_history');
    setState(() => _messages.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Sinella AI",style: TextStyle(fontFamily: "Delius"),),
        backgroundColor: const Color(0xFF6d0a9d),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: clearHistory,
            tooltip: "Effacer l'historique",
          )
        ],
      ),
      body: Container(
        color: const Color(0xFF1A1A1A),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  final isUser = msg["role"] == "user";
                  return Align(
                    alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isUser ? const Color(0xFF6d0a9d) : Colors.grey[850],
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: isUser ? const Radius.circular(16) : Radius.zero,
                          bottomRight: isUser ? Radius.zero : const Radius.circular(16),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(2, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        msg["content"]!,
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.black,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: "Écris ton message...",
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: sendMessage,
                    icon: const Icon(Icons.send, color: Color(0xFF6d0a9d)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
