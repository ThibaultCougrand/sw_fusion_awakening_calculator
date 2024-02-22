import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/application/providers/awakening_calc_providers.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster.dart';

class AddMonstersGridItem extends ConsumerWidget {
  const AddMonstersGridItem({
    super.key,
    required this.imagePath,
    required this.monster,
  });

  final String imagePath;
  final Monster monster;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final number = ref
        .watch(monsterSelectedListProvider)
        .where((e) => e == monster)
        .length;

    return Stack(
      children: [
        if (number > 0)
          Align(
            alignment: Alignment.topRight,
            child: Container(
              height: 25,
              width: 25,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Center(
                child: Text(
                  '$number',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        if (number > 0)
          Align(
            alignment: Alignment.topLeft,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 25,
                width: 25,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Center(
                  child: Icon(
                    Icons.remove_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: GestureDetector(
            onTap: () {},
            child: Image.asset(
              imagePath,
              cacheHeight: 80,
              height: 80,
              cacheWidth: 80,
              width: 80,
            ),
          ),
        ),
      ].reversed.toList(),
    );
  }
}
