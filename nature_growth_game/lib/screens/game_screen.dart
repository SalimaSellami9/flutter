import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/tree.dart';
import '../models/weather.dart';
import '../widgets/tree_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {

  // 🌳 ÉTAT DU JEU
  late Tree myTree;
  final box = Hive.box('treeBox');

  // 🌦️ MÉTÉO
  Weather currentWeather = Weather.sunny;

  @override
  void initState() {
    super.initState();

    final savedTree = box.get('tree');

    if (savedTree != null) {
      myTree = Tree.fromMap(
        Map<String, dynamic>.from(savedTree),
      );
    } else {
      myTree = Tree(name: "شجرة");
    }
  }

  // 💾 SAUVEGARDE
  void saveTree() {
    box.put('tree', myTree.toMap());
  }

  // 🌦️ CHANGEMENT DE MÉTÉO
  void changeWeather() {
    final values = Weather.values;
    currentWeather =
    values[DateTime.now().millisecondsSinceEpoch % values.length];

    if (currentWeather == Weather.rainy) {
      myTree.water += 15;
    } else if (currentWeather == Weather.drought) {
      myTree.water -= 20;
    } else {
      myTree.sunlight += 10;
    }

    myTree.water = myTree.water.clamp(0, 100);
    myTree.sunlight = myTree.sunlight.clamp(0, 100);
  }

  // ⏭️ JOUR SUIVANT
  void nextDay() {
    setState(() {
      changeWeather();
      myTree.grow();
      myTree.checkHealth();
      saveTree();
    });
  }

  // 🖥️ INTERFACE
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("محاكاة نمو الشجرة 🌳")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // 🌦️ MÉTÉO
          Text(
            currentWeather == Weather.rainy
                ? "الطقس: ممطر 🌧️"
                : currentWeather == Weather.drought
                ? "الطقس: جفاف ☀️"
                : "الطقس: مشمس 🌤️",
            style: const TextStyle(fontSize: 20),
          ),

          const SizedBox(height: 20),

          // 🌱 ARBRE
          TreeWidget(tree: myTree),

          const SizedBox(height: 20),

          // 🎮 ACTIONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    myTree.applyWater();
                    saveTree();
                  });
                },
                child: const Text("سقي 💧"),
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    myTree.applySunlight();
                    saveTree();
                  });
                },
                child: const Text("شمس ☀️"),
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    myTree.applyFertilizer();
                    saveTree();
                  });
                },
                child: const Text("سماد 🌿"),
              ),
            ],
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: nextDay,
            child: const Text("اليوم التالي ⏭️"),
          ),
        ],
      ),
    );
  }
}
