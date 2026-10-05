import '../models/achievement/achievement_type.dart';
import '../models/achievement/achievement.dart';
import '../models/achievement/achievement_statistics.dart';
import '../repositories/achievement_repository.dart';
import 'package:flutter/foundation.dart';

class AchievementController extends ChangeNotifier {
  
  //final AchievementStatistics statistics;
  final AchievementRepository repository;

  AchievementController({required this.repository});



}