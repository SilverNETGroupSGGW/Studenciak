import 'achievement.dart';

const achievementDefinitions = <Achievement>[
  Achievement(
    id: 'first_shower',
    title: 'Świeży start',
    description: 'Weź swójpierwszy prysznic',
    milestones: [1],
  ),
  Achievement(
    id: 'showers_taken',
    title: 'Nie boję się wody',
    description: 'Weź X pryszniców',
    milestones: [5, 25, 100],
  ),
  Achievement(
    id: 'tap_games_won',
    title: 'Klik, klik, klik!',
    description: 'Wygraj X gier w trybie tap',
    milestones: [1, 10, 50, 100],
  ),
  Achievement(
    id: 'typing_games_won',
    title: 'Szybkie palce',
    description: 'Wygraj X gier w trybie typing',
    milestones: [1, 10, 50, 100],
  ),
  Achievement(
    id: 'money_earned',
    title: 'Ciężko pracujący student',
    description: 'Zarób trochę pieniędzy',
    milestones: [100, 1000, 5000],
  ),
  Achievement(
    id: 'level_reached',
    title: 'Student z doświadczeniem akademickim',
    description: 'Osiągnij poziom X',
    milestones: [2, 5, 10],
  ),
];