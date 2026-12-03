import 'package:flutter/material.dart';

import 'grade.dart';

void main() => runApp(const GradeApp());

class GradeApp extends StatelessWidget {
  const GradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab L2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF324B96)),
      home: const GradePage(),
    );
  }
}

/// Made-up data. The long name checks that text wraps.
const students = <Student>[
  Student(name: 'Nok Srisuk', score: 85),
  Student(name: 'Somchai Jaidee', nickname: 'Chai', score: 79.5),
  Student(name: 'Supitcha Wongsawat-Rattanaporn Na Ayutthaya', score: 49.5),
];

class GradePage extends StatelessWidget {
  const GradePage({super.key, this.items = students});

  final List<Student> items;

  static const double breakpoint = 600;

  @override
  Widget build(BuildContext context) {
    final avg = average(items);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab L2 · 67110643'),
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Average: ${avg.toStringAsFixed(1)} · ${gradeFor(avg)}',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final cards = [
                      for (final student in items) ResultCard(student: student),
                    ];
                    return SingleChildScrollView(
                      child: box.maxWidth > breakpoint
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final card in cards) Expanded(child: card),
                              ],
                            )
                          : Column(children: cards),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One result card.
class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(child: Text(student.grade)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(student.displayName, style: theme.textTheme.titleMedium),
                  Text(
                    'Score: ${student.score.toStringAsFixed(1)}',
                    style: theme.textTheme.bodyMedium,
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
