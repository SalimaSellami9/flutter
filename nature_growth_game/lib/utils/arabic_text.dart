class Tree {
  String name;
  double water;    // 0 à 100
  double sunlight; // 0 à 100
  double nutrients;// 0 à 100
  int age;         // âge en jours
  bool sick;       // maladie

  Tree({
    required this.name,
    this.water = 50,
    this.sunlight = 50,
    this.nutrients = 50,
    this.age = 0,
    this.sick = false,
  });

  void grow() {
    if (!sick) {
      age++;
      water -= 5;
      sunlight -= 5;
      nutrients -= 3;
    }
  }

  void applyWater() => water = (water + 20).clamp(0, 100);
  void applySunlight() => sunlight = (sunlight + 20).clamp(0, 100);
  void applyFertilizer() => nutrients = (nutrients + 15).clamp(0, 100);

  void checkHealth() {
    sick = water < 20 || sunlight < 20 || nutrients < 10;
  }
}
