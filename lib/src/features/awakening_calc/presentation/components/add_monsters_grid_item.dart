import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/datas/monsters_datas.dart';

class AddMonstersGridItem extends ConsumerWidget {
  const AddMonstersGridItem({
    super.key,
    required this.imagePath,
  });

  final String imagePath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Image.asset(
      imagePath,
      cacheHeight: 80,
      height: 80,
      cacheWidth: 80,
      width: 80,
    );
  }
}
