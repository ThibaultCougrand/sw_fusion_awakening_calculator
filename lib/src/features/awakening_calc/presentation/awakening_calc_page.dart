import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sw_fusion_awakening_calculator/src/constants/app_sizes.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster_list.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/presentation/components/monsters_grid_item.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/presentation/components/add_monsters_modal.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/presentation/components/total_essences_container.dart';

class AwakeningCalcPage extends ConsumerWidget {
  const AwakeningCalcPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final monsterList = ref.watch(monsterListProvider);
    final nat5 = monsterList.where((e) => e.naturalStars == 5).toSet().toList();
    final nat4 = monsterList.where((e) => e.naturalStars == 4).toSet().toList();
    final nat3 = monsterList.where((e) => e.naturalStars == 3).toSet().toList();
    final nat2 = monsterList.where((e) => e.naturalStars == 2).toSet().toList();

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSizes.p24),
                  child: Text(
                    "Monstres 5 étoiles",
                    style: GoogleFonts.nunito(fontSize: AppSizes.p24),
                  ),
                ),
                GridView.builder(
                  itemCount: nat5.length,
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 100,
                  ),
                  itemBuilder: (context, index) => MonstersGridItem(
                    imagePath:
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/monsters/5nat/${nat5[index].formatedName}.png',
                    monster: nat5[index],
                    isHome: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSizes.p24),
                  child: Text(
                    "Monstres 4 étoiles",
                    style: GoogleFonts.nunito(fontSize: AppSizes.p24),
                  ),
                ),
                GridView.builder(
                  itemCount: nat4.length,
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 100,
                  ),
                  itemBuilder: (context, index) => MonstersGridItem(
                    imagePath:
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/monsters/4nat/${nat4[index].formatedName}.png',
                    monster: nat4[index],
                    isHome: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSizes.p24),
                  child: Text(
                    "Monstres 3 étoiles",
                    style: GoogleFonts.nunito(fontSize: AppSizes.p24),
                  ),
                ),
                GridView.builder(
                  itemCount: nat3.length,
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 100,
                  ),
                  itemBuilder: (context, index) => MonstersGridItem(
                    imagePath:
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/monsters/3nat/${nat3[index].formatedName}.png',
                    monster: nat3[index],
                    isHome: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSizes.p24),
                  child: Text(
                    "Monstres 2 étoiles",
                    style: GoogleFonts.nunito(fontSize: AppSizes.p24),
                  ),
                ),
                GridView.builder(
                  itemCount: nat2.length,
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 100,
                  ),
                  itemBuilder: (context, index) => MonstersGridItem(
                    imagePath:
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/monsters/2nat/${nat2[index].formatedName}.png',
                    monster: nat2[index],
                    isHome: true,
                  ),
                ),
                const SizedBox(height: 300),
              ],
            ),
          ),
          const Align(
            alignment: Alignment.bottomCenter,
            child: TotalEssencesContainer(),
          ),
        ],
      ),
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
