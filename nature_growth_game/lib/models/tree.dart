class Tree {
  double water;
  double sunlight;
  double nutrients;
  int age;
  bool sick;

  Tree({
    this.water = 50,
    this.sunlight = 50,
    this.nutrients = 50,
    this.age = 0,
    this.sick = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'water': water,
      'sunlight': sunlight,
      'nutrients': nutrients,
      'age': age,
      'sick': sick,
    };
  }

  factory Tree.fromMap(Map map) {
    return Tree(
      water: map['water'],
      sunlight: map['sunlight'],
      nutrients: map['nutrients'],
      age: map['age'],
      sick: map['sick'],
    );
  }
}
