class ModelConfig {
  static const int maxHp = 100;
  static const int maxHunger = 100;
  static const int maxHappiness = 100;
  static const int maxEnergy = 100;
  static const int maxWeight = 200;
  static const int maxCleanliness = 100;
  static const int maxEducation = 100;
  static const int maxStress = 100;
  static const int maxCaffeine = 100;
  static const int maxBeer = 100;

  static const int stressLowBeerThreshold = 20;
  static const int stressHighCaffeineThreshold = 70;

  static const int layerHpThreshold = 50;
  static const int layerHungerThreshold = 30;
  static const int layerEnergyThreshold = 20;
  static const int layerCleanlinessThreshold = 30;
  static const int layerHappinessThreshold = 40;
  static const int layerStressThreshold = 80;
  static const int layerBeerDrunkThreshold = 60;
  static const int relaxHappinessThreshold = 60;

  static const int starvationThreshold = 30;
}

class ActivityConfig {
  static const int tutoringPrice = 50;
  static const int tutoringEducationGain = 30;

  static const int pillPrice = 5;
  static const int pillHpGain = 5;

  static const int poolPrice = 8;
  static const int poolSecondsPerKg = 15;
  static const int poolSecondsPerHappiness = 10;
  static const int poolMaxWeightLoss = 20;
  static const int poolEnergyPerKg = 5;
  static const int poolMinWeight = 30;
}

class DefaultModelConfig {
  static const int money = 100;
  static const int hp = 100;
  static const int hunger = 50;
  static const int happiness = 50;
  static const int energy = 100;
  static const int weight = 100;
  static const int cleanliness = 50;
  static const int education = 0;
  static const int stress = 20;
  static const int caffeine = 0;
  static const int beer = 0;
}

class TestModelConfig {
  static const int money = 1000;
  static const int hp = 80;
  static const int hunger = 50;
  static const int happiness = 30;
  static const int energy = 60;
  static const int weight = 100;
  static const int cleanliness = 40;
  static const int education = 50;
  static const int stress = 40;
  static const int caffeine = 30;
  static const int beer = 20;
}

class TimeDecayConfig {
  static const int educationDecay = 1;
  static const int cleanlinessDecay = 1;
  static const int hungerDecay = 1;
  static const int happinessDecay = 1;
  static const int energyDecay = 1;

  static const int stressDecayDivisor = 4;
  static const int beerDecayMultiplier = 2;
  static const int beerDecayDivisor = 3;
}
