import 'package:flutter/material.dart';

const appTitle = 'Flutter Campus Map Demo';
const appSubtitle = 'Browse sample campus places and use the structure for a future interactive map.';
const sampleItems = <String>[
  'Main gate',
  'Library',
  'Computer lab',
  'Seminar hall',
];

void main() => runApp(const StarterApp());

class StarterApp extends StatelessWidget {
  const StarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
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
  final Set<int> completed = <int>{};

  @override
  Widget build(BuildContext context) {
    final done = completed.length;
    final progress = sampleItems.isEmpty ? 0.0 : done / sampleItems.length;

    return Scaffold(
      appBar: AppBar(title: const Text(appTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(appSubtitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          LinearProgressIndicator(value: progress),
          const SizedBox(height: 8),
          Text(done.toString() + ' of ' + sampleItems.length.toString() + ' items completed'),
          const SizedBox(height: 16),
          for (var i = 0; i < sampleItems.length; i++)
            Card(
              child: CheckboxListTile(
                value: completed.contains(i),
                title: Text(sampleItems[i]),
                onChanged: (value) {
                  setState(() {
                    if (value == true) {
                      completed.add(i);
                    } else {
                      completed.remove(i);
                    }
                  });
                },
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => setState(completed.clear),
        icon: const Icon(Icons.refresh),
        label: const Text('Reset'),
      ),
    );
  }
}