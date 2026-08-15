import 'package:flutter/material.dart';
import '../models/pou.dart';
import '../repositiories/pou_repository.dart';

class HomeScreen extends StatefulWidget {
  final PouRepository pouRepository;

  const HomeScreen({
    super.key,
    required this.pouRepository,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(80),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeScreenState extends State<HomeScreen> {
  Pou? pou;

  @override
  void initState() {
    super.initState();
    loadPou();
  }

  Future<void> loadPou() async {
    final loadedPou = await widget.pouRepository.getOrCreatePou();

    setState(() {
      pou = loadedPou;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 117, 212, 16),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 20),
              child: Column(
                children: [
                  Text(
                    'Home Screen!',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Icon(
                    Icons.home,
                    size: 60,
                    color: Colors.white,
                  ),
                ],
              ),
            ),

            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      pou?.name ?? 'Brak Pou',
                      style: const TextStyle(
                        fontSize: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _StatCard(
                          label: 'HP',
                          value: '${pou?.hp ?? 0}',
                        ),
                        const SizedBox(width: 16),
                        _StatCard(
                          label: 'Money',
                          value: '${pou?.money ?? 0}',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}