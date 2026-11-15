class Pou {
  final int id;
  final String name;
  final int money;
  final int energy;
  final int hp;
  final int hunger;
  final int happiness;
  final int weight;
  final int cleanliness;
  final int education;
  final int stress;
  final int caffeine;
  final int beer;
  final int level;
  final int experience;

  final bool isSleeping;
  final bool isTakingShower;
  final DateTime lastUpdated;

  //Daily task
  final DateTime? taskDate;
  final int taskType;
  final int taskTarget1;
  final int taskTarget2;
  final int taskProgress;
  final bool taskThresholdReached;
  final bool taskFailed;
  final String taskDescription;

  //Clothes
  final bool hasHat;
  final bool hasTshirt;
  final bool hasHoodie;
  final bool hasJacket;
  final bool hasPants;
  final bool hasShoes;

  Pou({
    required this.id,
    required this.name,
    required this.money,
    required this.energy,
    required this.hp,
    required this.hunger,
    required this.happiness,
    required this.weight,
    required this.cleanliness,
    required this.education,
    required this.stress,
    required this.caffeine,
    required this.beer,
    required this.level,
    required this.experience,

    this.isSleeping = false,
    this.isTakingShower = false,
    required this.lastUpdated,

    this.taskDate,
    this.taskType = -1,
    this.taskTarget1 = 0,
    this.taskTarget2 = 0,
    this.taskProgress = 0,
    this.taskThresholdReached = false,
    this.taskFailed = false,
    this.taskDescription =
        "Kliknij w kalendarz, aby wylosować zadanie na dziś.",

    this.hasHat = false,
    this.hasTshirt = false,
    this.hasHoodie = false,
    this.hasJacket = false,
    this.hasPants = false,
    this.hasShoes = false,
  });

  Pou copyWith({
    int? id,
    String? name,
    int? money,
    int? energy,
    int? hp,
    int? hunger,
    int? happiness,
    int? weight,
    int? cleanliness,
    int? education,
    int? stress,
    int? caffeine,
    int? beer,
    int? level,
    int? experience,

    bool? isSleeping,
    bool? isTakingShower,
    DateTime? lastUpdated,

    DateTime? taskDate,
    int? taskType,
    int? taskTarget1,
    int? taskTarget2,
    int? taskProgress,
    bool? taskThresholdReached,
    bool? taskFailed,
    String? taskDescription,
    bool clearTaskDate = false,

    //Clothes
    bool? hasHat,
    bool? hasTshirt,
    bool? hasHoodie,
    bool? hasJacket,
    bool? hasPants,
    bool? hasShoes,
  }) {
    return Pou(
      id: id ?? this.id,
      name: name ?? this.name,
      money: money ?? this.money,
      energy: energy ?? this.energy,
      hp: hp ?? this.hp,
      hunger: hunger ?? this.hunger,
      happiness: happiness ?? this.happiness,
      weight: weight ?? this.weight,
      cleanliness: cleanliness ?? this.cleanliness,
      education: education ?? this.education,
      stress: stress ?? this.stress,
      caffeine: caffeine ?? this.caffeine,
      beer: beer ?? this.beer,
      level: level ?? this.level,
      experience: experience ?? this.experience,

      isSleeping: isSleeping ?? this.isSleeping,
      isTakingShower: isTakingShower ?? this.isTakingShower,
      lastUpdated: lastUpdated ?? this.lastUpdated,

      taskDate: clearTaskDate ? null : (taskDate ?? this.taskDate),
      taskType: taskType ?? this.taskType,
      taskTarget1: taskTarget1 ?? this.taskTarget1,
      taskTarget2: taskTarget2 ?? this.taskTarget2,
      taskProgress: taskProgress ?? this.taskProgress,
      taskThresholdReached: taskThresholdReached ?? this.taskThresholdReached,
      taskFailed: taskFailed ?? this.taskFailed,
      taskDescription: taskDescription ?? this.taskDescription,

      hasHat: hasHat ?? this.hasHat,
      hasTshirt: hasTshirt ?? this.hasTshirt,
      hasHoodie: hasHoodie ?? this.hasHoodie,
      hasJacket: hasJacket ?? this.hasJacket,
      hasPants: hasPants ?? this.hasPants,
      hasShoes: hasShoes ?? this.hasShoes,
    );
  }
}
