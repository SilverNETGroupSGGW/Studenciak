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
  final int level;
  final int experience;

  final bool isSleeping;
  final bool isTakingShower;
  final bool isLearning;

  final DateTime lastUpdated;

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
    required this.level,
    required this.experience,

    this.isSleeping = false,
    this.isTakingShower = false,
    this.isLearning = false,

    required this.lastUpdated,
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
    int? level,
    int? experience,

    bool? isSleeping,
    bool? isTakingShower,
    bool? isLearning,

    DateTime? lastUpdated,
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
      level: level ?? this.level,
      experience: experience ?? this.experience,
      isSleeping: isSleeping ?? this.isSleeping,
      isTakingShower: isTakingShower ?? this.isTakingShower,
      isLearning: isLearning ?? this.isLearning,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

}