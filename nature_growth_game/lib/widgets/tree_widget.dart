import 'package:flutter/material.dart';
import '../models/tree.dart';

class TreeWidget extends StatelessWidget {
  final Tree tree;

  const TreeWidget({Key? key, required this.tree}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String stage;
    if (tree.age < 3) stage = 'assets/sapling.png';
    else if (tree.age < 6) stage = 'assets/young_tree.png';
    else stage = 'assets/mature_tree.png';

    return Column(
      children: [
        Image.asset(stage, width: 100, height: 150),
        Text(
          tree.sick ? "مريض 🌵" : "صحي ✅",
          style: TextStyle(color: tree.sick ? Colors.red : Colors.green, fontSize: 18),
        ),
      ],
    );
  }
}
