import 'package:flutter/material.dart';
import 'package:pou_student/controllers/achievement_controller.dart';

class AchievementsWidget extends StatelessWidget {

  final AchievementController achievementController; 

  const AchievementsWidget({super.key, required this.achievementController});

  @override
  Widget build(BuildContext context) {
    // wyświetlanie listy osiągnięć
    return ListView.builder(
      itemCount: achievementController.achievements.length,
      itemBuilder: (context, index) {
        final achievement = achievementController.achievements[index];
        final progress = achievementController.progressFor(achievement.id);

        return ListTile(
          title: Text(achievement.title),
          subtitle: Text(achievement.description),
          trailing: Text(
            progress != null
                ? '${progress.completedMilestones}/${achievement.milestones.length}'
                : '0/${achievement.milestones.length}',
          ),
          leading: Text(progress != null ? progress.value.toString() : '0'), 
        );
      },
    );  
  }
}