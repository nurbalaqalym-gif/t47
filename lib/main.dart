import 'package:flutter/material.dart';

void main() {
  runApp(const UniqueKeyStyledApp());
}

class UniqueKeyStyledApp extends StatelessWidget {
  const UniqueKeyStyledApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniqueKey',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D1017),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF59E0B),
          secondary: Color(0xFF38BDF8),
        ),
      ),
      home: const UniqueKeyDemoScreen(),
    );
  }
}

class BoxItem {
  final String label;
  final Color color;

  const BoxItem({required this.label, required this.color});
}

class UniqueKeyDemoScreen extends StatefulWidget {
  const UniqueKeyDemoScreen({super.key});

  @override
  State<UniqueKeyDemoScreen> createState() => _UniqueKeyDemoScreenState();
}

class _UniqueKeyDemoScreenState extends State<UniqueKeyDemoScreen> {
  List<BoxItem> _boxes = const [
    BoxItem(label: 'A', color: Color(0xFFF59E0B)), // Жылы кәріптас түс
    BoxItem(label: 'B', color: Color(0xFF0284C7)), // Қанық көгілдір түс
  ];

  void _swapBoxes() {
    setState(() {
      _boxes = _boxes.reversed.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.chevron_left, size: 28),
        ),
        title: const Text(
          'UniqueKey',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _boxes.map((box) {
            // UniqueKey әр қайта құру сайын жаңа кілт береді, сондықтан
            // орын алмастырғанда виджет өз күйін (State) қайтадан жаңадан бастайды.
            return _ColorBlock(key: UniqueKey(), item: box);
          }).toList(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _swapBoxes,
        backgroundColor: const Color(0xFF1E2636),
        foregroundColor: const Color(0xFFF59E0B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFF59E0B), width: 1.5),
        ),
        tooltip: 'Орын алмастыру',
        child: const Icon(Icons.swap_horiz),
      ),
    );
  }
}

class _ColorBlock extends StatefulWidget {
  final BoxItem item;

  const _ColorBlock({super.key, required this.item});

  @override
  State<_ColorBlock> createState() => _ColorBlockState();
}

class _ColorBlockState extends State<_ColorBlock> {
  int _localTaps = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _localTaps++),
      child: Container(
        width: 112,
        height: 112,
        decoration: BoxDecoration(
          color: widget.item.color,
          boxShadow: [
            BoxShadow(
              color: widget.item.color.withOpacity(0.35),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.item.label,
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            if (_localTaps > 0)
              Text(
                'басу: $_localTaps',
                style: const TextStyle(fontSize: 11, color: Colors.white70),
              ),
          ],
        ),
      ),
    );
  }
}
