import 'package:flutter/material.dart';

import '../mvc/controllers/home_controller.dart';
import '../widgets/feature_card.dart';

class HomeScreen extends StatelessWidget {
  final HomeController controller;

  const HomeScreen({super.key, this.controller = const HomeController()});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final maxWidth = media.size.width;
    final isWide = maxWidth > 600;
    final horizontalPadding = isWide ? 32.0 : 16.0;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Design your flow',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'Every element is measured for clarity on any screen size, from phones to large tablets.',
                style: TextStyle(color: Colors.grey.shade700, fontSize: 16),
              ),
              const SizedBox(height: 22),
              LayoutBuilder(builder: (context, constraints) {
                final heroWidth = constraints.maxWidth;
                return Container(
                  width: heroWidth,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [Colors.deepPurple.shade700, Colors.indigo.shade700],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withAlpha(76),
                        blurRadius: 18,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Pulse Workspace',
                            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white24,
                              elevation: 0,
                            ),
                            child: const Text('New session'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Stay curious, stay calm. The layout grows with you.',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        children: ['Focus', 'Energy', 'Insights'].map((label) {
                          return Chip(
                            label: Text(label),
                            backgroundColor: Colors.white24,
                            labelStyle: const TextStyle(color: Colors.white),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 24),
              Text(
                'Core experiences',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              LayoutBuilder(builder: (context, constraints) {
                final columnWidth = isWide
                    ? (constraints.maxWidth - 16) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: controller.features
                      .map((feature) => SizedBox(
                            width: columnWidth.clamp(220.0, constraints.maxWidth),
                            child: FeatureCard(item: feature),
                          ))
                      .toList(),
                );
              }),
              const SizedBox(height: 28),
              Text(
                'Why Pulse stands out',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: controller.highlights
                    .map(
                      (text) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.check_circle_outline, color: Colors.deepPurple, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                text,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Start planning'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Browse templates'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
