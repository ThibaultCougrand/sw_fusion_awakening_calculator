import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/application/providers/awakening_calc_providers.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster_list.dart';

class MonstersGridItem extends ConsumerWidget {
  const MonstersGridItem({
    super.key,
    required this.imagePath,
    required this.monster,
    required this.isHome,
  });

  final String imagePath;
  final Monster monster;
  final bool isHome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final number = isHome
        ? ref.watch(monsterListProvider).where((e) => e == monster).length
        : ref
            .watch(monsterSelectedListProvider)
            .where((e) => e == monster)
            .length;

    return Stack(
      children: [
        if (number > 0)
          Positioned(
            top: 3,
            right: 3,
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
          Positioned(
            top: 3,
            left: 3,
            child: GestureDetector(
              onTap: () {
                if (isHome) {
                  ref.read(monsterListProvider.notifier).deleteMonster(monster);
                } else {
                  ref
                      .read(monsterSelectedListProvider.notifier)
                      .deleteMonster(monster);
                }
              },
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
        if (number > 0 && isHome)
          Positioned(
            bottom: 3,
            left: 3,
            child: GestureDetector(
              onTap: () {
                ref.read(monsterListProvider.notifier).addMonster(monster);
              },
              child: Container(
                height: 25,
                width: 25,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Center(
                  child: Icon(
                    Icons.add_rounded,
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
            onTap: () {
              if (isHome) {
              } else {
                ref
                    .read(monsterSelectedListProvider.notifier)
                    .addMonster(monster);
              }
            },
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
