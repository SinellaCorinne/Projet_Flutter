import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'pages/welcome_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // ✅ Initialise GetStorage avant le runApp
  runApp(const SinellaAI());
}

class SinellaAI extends StatelessWidget {
  const SinellaAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sinella AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1A1A1A),
        primaryColor: const Color(0xFF6d0a9d),
        colorScheme: ColorScheme.dark(primary: const Color(0xFF6d0a9d)),
      ),
      home: const WelcomePage(),
    );
  }
}
