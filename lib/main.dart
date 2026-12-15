
import 'package:flutter/material.dart';

void main() {
  runApp(const KrdAI());
}

class KrdAI extends StatelessWidget {
  const KrdAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KRD AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101116),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();
  final List<String> messages = [];
  String language = 'کوردی سۆرانی';
  String mode = 'Chat';

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add(text);
      messages.add('بەخێربێیت بۆ KRD AI! 🤖');
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'KRD AI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (value) => setState(() => language = value),
            itemBuilder: (context) => [
              'کوردی سۆرانی',
              'کوردی کرمانجی',
              'English',
              'العربية',
            ].map((v) => PopupMenuItem(
              value: v,
              child: Text(v),
            )).toList(),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Icon(
            Icons.smart_toy,
            size: 65,
            color: Colors.deepPurpleAccent,
          ),
          const Text(
            'KRD AI',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            language,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 8,
            children: ['Chat', 'Image', 'Video'].map((item) {
              return ChoiceChip(
                label: Text(item),
                selected: mode == item,
                onSelected: (_) => setState(() => mode = item),
              );
            }).toList(),
          ),
          const Divider(height: 25),
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Text(
                      'پرسیارێکت هەیە؟ لێرە بینووسە!',
                      style: TextStyle(color: Colors.white70),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      return Align(
                        alignment: index.isEven
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: index.isEven
                                ? Colors.deepPurple
                                : const Color(0xFF292A35),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(messages[index]),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'پەیامەکەت بنووسە...',
                      filled: true,
                      fillColor: const Color(0xFF252630),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(
                    Icons.send,
                    color: Colors.deepPurpleAccent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
