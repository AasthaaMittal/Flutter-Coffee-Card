import 'package:coffee_card/styled_button.dart';
import 'package:flutter/material.dart';

class CoffeePrefs extends StatefulWidget {
  const CoffeePrefs({super.key});

  @override
  State<CoffeePrefs> createState() => _CoffeePrefsState();
}

class _CoffeePrefsState extends State<CoffeePrefs> {
  int strength = 1;
  int sugar = 1;

  void increaseStrength() {
    setState(() {
      strength = strength < 5 ? strength+1 : 1;
    });
  }

  void increaseSugar() {
    setState(() {
      sugar = sugar < 5 ? sugar+1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text('Strength: '),
            for (int i=0; i<strength; i++)
              Image.asset(
                'assets/img/coffee_bean.png',
                height: 20,
                width: 20,
                colorBlendMode: BlendMode.multiply,
                color: Colors.brown[100]
              ),
            const Expanded(child: SizedBox()),
            StyledButton(onPressed: increaseStrength, child: Text('+'))
          ]
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Text('Sugar: '),

            if (sugar == 0)
              Text('No sugar'),
            for (int i=0; i<sugar; i++)
              Image.asset(
                'assets/img/sugar_cube.png',
                height: 20,
                width: 20,
                colorBlendMode: BlendMode.multiply,
                color: Colors.brown[100]
              ),
            const Expanded(child: SizedBox()),
            StyledButton(onPressed: increaseSugar, child: Text('+'))
          ]
        )
      ],
    );
  }
}