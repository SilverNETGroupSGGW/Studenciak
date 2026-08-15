class Pou {
  final int id;
  final String name;
  final int money;
  final int energy;
  final int hp;
  final int hunger;
  final int happiness;

  Pou({
    required this.id,
    required this.name,
    required this.money,
    required this.energy,
    required this.hp,
    required this.hunger,
    required this.happiness,
  });

  Pou copyWith({
    int? id,
    String? name,
    int? money,
    int? energy,
    int? hp,
    int? hunger,
    int? happiness,
  }) {
    return Pou(
      id: id ?? this.id,
      name: name ?? this.name,
      money: money ?? this.money,
      energy: energy ?? this.energy,
      hp: hp ?? this.hp,
      hunger: hunger ?? this.hunger,
      happiness: happiness ?? this.happiness,
    );
  }
  
}