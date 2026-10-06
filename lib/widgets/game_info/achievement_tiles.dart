import 'package:flutter/material.dart';
import 'package:pou_student/controllers/achievement_controller.dart';
import 'package:pou_student/models/achievement/achievement.dart';

class AchievementTiles extends StatelessWidget {
  final AchievementController achievementController;
  final AchievementType type;

  const AchievementTiles({
    super.key,
    required this.achievementController,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final achievements = achievementController.achievements
        .where((achievement) => achievement.type == type)
        .toList();

    return ListView.builder(
      itemCount: achievements.length,
      itemBuilder: (context, index) {
        final achievement = achievements[index];
        final progress = achievementController.progressFor(achievement.id);
        final currentValue = progress?.value ?? 0;
        final nextMilestone = achievement.milestones.firstWhere(
          (milestone) => milestone > currentValue,
          orElse: () => achievement.milestones.last,
        );
        final progressValue = nextMilestone == 0
            ? 1.0
            : (currentValue / nextMilestone).clamp(0.0, 1.0);

        return ListTile(
          title: Text(achievement.title),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(achievement.description),
              const SizedBox(height: 6),
              LinearProgressIndicator(value: progressValue),
              const SizedBox(height: 2),
              Text('$currentValue / $nextMilestone'),
            ],
          ),
          trailing: Text(
            '${progress?.completedMilestones ?? 0}/'
            '${achievement.milestones.length}',
          ),
        );
      },
    );
  }
}
