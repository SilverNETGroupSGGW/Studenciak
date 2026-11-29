import 'package:flutter/material.dart';

import '../../controllers/achievement_controller.dart';
import '../../models/achievement/achievement.dart';

import 'achievement_tiles.dart';

class AchievementsWidget extends StatefulWidget {
  final AchievementController achievementController;

  const AchievementsWidget({super.key, required this.achievementController});

  @override
  State<AchievementsWidget> createState() => _AchievementsWidgetState();
}

class _AchievementsWidgetState extends State<AchievementsWidget> {
  AchievementType? selectedType;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.achievementController,
      builder: (context, _) {
        final type = selectedType;

        if (type != null) {
          return _buildAchievementList(type);
        }

        return _buildTypeList();
      },
    );
  }

  Widget _buildTypeList() {
    final types = AchievementType.values;

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Osiągnięcia',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: types.length,
            itemBuilder: (context, index) {
              final type = types[index];
              final achievements = widget.achievementController.achievements
                  .where((achievement) => achievement.type == type)
                  .toList();

              return ListTile(
                leading: Icon(_iconFor(type)),
                title: Text(_labelFor(type)),
                subtitle: Text(_countLabel(achievements.length)),
                trailing: const Icon(Icons.chevron_right),
                onTap: achievements.isEmpty
                    ? null
                    : () => setState(() => selectedType = type),
              );
            },
          ),
        ),
        _buildCloseButton(),
      ],
    );
  }

  Widget _buildAchievementList(AchievementType type) {
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'Wróć',
              onPressed: () => setState(() => selectedType = null),
              icon: const Icon(Icons.arrow_back),
            ),
            Expanded(
              child: Text(
                _labelFor(type),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: AchievementTiles(
            achievementController: widget.achievementController,
            type: type,
          ),
        ),
        _buildCloseButton(),
      ],
    );
  }

  Widget _buildCloseButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: const Text('Zamknij'),
      ),
    );
  }

  String _countLabel(int count) {
    final lastDigit = count % 10;
    final lastTwoDigits = count % 100;

    if (count == 1) return '1 osiągnięcie';
    if (lastDigit >= 2 &&
        lastDigit <= 4 &&
        (lastTwoDigits < 12 || lastTwoDigits > 14)) {
      return '$count osiągnięcia';
    }
    return '$count osiągnięć';
  }

  String _labelFor(AchievementType type) {
    switch (type) {
      case AchievementType.lifestyle:
        return 'Styl życia';
      case AchievementType.economy:
        return 'Ekonomia';
      case AchievementType.progression:
        return 'Postęp';
      case AchievementType.minigames:
        return 'Minigry';
      case AchievementType.university:
        return 'Uczelnia';
    }
  }

  IconData _iconFor(AchievementType type) {
    switch (type) {
      case AchievementType.lifestyle:
        return Icons.favorite;
      case AchievementType.economy:
        return Icons.monetization_on;
      case AchievementType.progression:
        return Icons.trending_up;
      case AchievementType.minigames:
        return Icons.sports_esports;
      case AchievementType.university:
        return Icons.school;
    }
  }
}
