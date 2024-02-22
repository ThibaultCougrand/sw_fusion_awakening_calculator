import 'package:flutter/material.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/presentation/components/add_monsters_modal.dart';

class AwakeningCalcPage extends StatefulWidget {
  const AwakeningCalcPage({super.key});

  @override
  State<AwakeningCalcPage> createState() => _AwakeningCalcPageState();
}

class _AwakeningCalcPageState extends State<AwakeningCalcPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const AddMonstersModal(),
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
