import 'achievement.dart';

const achievementDefinitions = <Achievement>[
  Achievement(
    id: 'first_shower',
    type: AchievementType.lifestyle,
    title: 'Świeży start',
    description: 'Weź swój pierwszy prysznic',
    milestones: [1],
  ),
  Achievement(
    id: 'showers_taken',
    type: AchievementType.lifestyle,
    title: 'Nie boję się wody',
    description: 'Weź X pryszniców',
    milestones: [5, 25, 100],
  ),
  Achievement(
    id: 'food_eaten',
    type: AchievementType.lifestyle,
    title: 'Smacznego!',
    description: 'Zjedz X produktów',
    milestones: [5, 25, 100],
  ),
  Achievement(
    id: 'consumed_piwo',
    type: AchievementType.lifestyle,
    title: 'Koneser',
    description: 'Wypij X piw',
    milestones: [1, 10, 50],
  ),
  Achievement(
    id: 'items_bought',
    type: AchievementType.economy,
    title: 'Zakupy',
    description: 'Kup X przedmiotów',
    milestones: [1, 10, 50],
  ),
  Achievement(
    id: 'tap_games_won',
    type: AchievementType.minigames,
    title: 'Klik, klik, klik!',
    description: 'Wygraj X gier w klikanie',
    milestones: [1, 10, 50, 100],
  ),
  Achievement(
    id: 'typing_games_won',
    title: 'Szybkie palce',
    type: AchievementType.minigames,
    description: 'Wygraj X gier w pisanie na czas',
    milestones: [1, 10, 50, 100],
  ),
  Achievement(
    id: 'money_earned',
    type: AchievementType.economy,
    title: 'Ciężko pracujący student',
    description: 'Zarób trochę pieniędzy',
    milestones: [100, 1000, 5000],
  ),
  Achievement(
    id: 'level_reached',
    type: AchievementType.progression,
    title: 'Student z doświadczeniem akademickim',
    description: 'Osiągnij poziom X',
    milestones: [2, 5, 10],
  ),
  Achievement(
    id: 'completed_tasks',
    type: AchievementType.university,
    title: 'Sumienny student',
    description: 'Ukończ X zadań dziennych',
    milestones: [1, 5, 25],
  ),
];
