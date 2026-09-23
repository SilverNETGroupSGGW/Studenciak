import 'dart:math';

class DailyTaskData {
  final int type;
  final int target1;
  final int target2;
  final String description;

  DailyTaskData({
    required this.type,
    required this.target1,
    required this.target2,
    required this.description,
  });
}

class DailyTaskGenerator {
  static DailyTaskData generateTask() {
    final random = Random();
    int taskType = random.nextInt(4);

    switch (taskType) {
      case 0:
        int minEducation = 50 + random.nextInt(31);
        int maxBeers = random.nextInt(3);
        return DailyTaskData(
          type: 0,
          target1: minEducation,
          target2: maxBeers,
          description:
              "Zbliża się kolokwium, pora coś zrobić. Utrzymaj tego dnia poziom obkucia powyżej "
              "$minEducation, możesz wypić maksymalnie $maxBeers szt. piwa. Powodzenia!",
        );
      case 1:
        int targetMoney = (5 + random.nextInt(16)) * 10;
        return DailyTaskData(
          type: 1,
          target1: targetMoney,
          target2: 0,
          description:
              "Uczelnia wygląda stabilnie. Najwyższa pora podjąć się kilku zleceń, by mieć na życie. Plan na dzisiaj: zarobić $targetMoney monet.",
        );
      case 2:
        int maxCleanliness = 20 + random.nextInt(31);
        return DailyTaskData(
          type: 2,
          target1: maxCleanliness,
          target2: 0,
          description:
              "Idź się umyj. Upewnij się, że tego dnia Twoja czystość w żadnym momencie nie spadnie poniżej $maxCleanliness.",
        );
      default:
        return DailyTaskData(
          type: 3,
          target1: 0,
          target2: 0,
          description:
              "Na dzisiaj nic nie ma. W sensie może jest, ale nie jest pilne. Baw się dobrze!",
        );
    }
  }
}
