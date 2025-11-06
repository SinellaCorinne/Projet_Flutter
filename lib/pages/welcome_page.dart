import 'package:flutter/material.dart';
import 'chat_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6d0a9d), Color(0xFF2C003E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome, color: Colors.white, size: 100),
            const SizedBox(height: 20),
            const Text(
              "Bienvenue sur Sinella AI",
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold,fontFamily: "Delius"),
            ),
            const SizedBox(height: 40),
            Container(width: 200,height: 150,
              child: Image.asset('assets/images/logoC.png',)),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF6d0a9d),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChatPage()),
              ),
              child: const Text("Commencer le chat",style: TextStyle(fontFamily: "Delius"),),
            ),
          ],
        ),
      ),
    );
  }
}
