import 'package:flutter/material.dart';
import '../services/ai_service.dart';

class AIScreen extends StatefulWidget {
  const AIScreen({super.key});

  @override
  State<AIScreen> createState() => _AIScreenState();
}

class _AIScreenState extends State<AIScreen> {
  final controller = TextEditingController();
  String output = "";
  bool loading = false;

  Future<void> generate() async {
    setState(() => loading = true);

    output = await AIService.askAI(controller.text);

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Business Assistant")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Ask business AI...",
              ),
            ),
            ElevatedButton(
              onPressed: generate,
              child: const Text("Generate"),
            ),
            const SizedBox(height: 20),
            loading ? const CircularProgressIndicator() : Text(output),
          ],
        ),
      ),
    );
  }
}
