import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sw_fusion_awakening_calculator/src/constants/app_sizes.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/application/providers/awakening_calc_providers.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/datas/monsters_datas.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster_list.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/presentation/components/monsters_grid_item.dart';

class AddMonstersModal extends ConsumerWidget {
  const AddMonstersModal({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: (MediaQuery.of(context).size.height * .9),
      ),
      child: SimpleDialog(
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.p32),
        children: [
          SizedBox(
            width: 500,
            height: (MediaQuery.of(context).size.height * .9) - 160,
            child: ScrollConfiguration(
              behavior:
                  ScrollConfiguration.of(context).copyWith(scrollbars: false),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSizes.p12,
                      ),
                      child: Text(
                        "Monstres 5 étoiles",
                        style: GoogleFonts.nunito(fontSize: AppSizes.p24),
                      ),
                    ),
                    GridView.builder(
                      itemCount: MonstersDatas.nat5.length,
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 100,
                      ),
                      itemBuilder: (context, index) => MonstersGridItem(
                        imagePath:
                            '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/monsters/5nat/${MonstersDatas.nat5[index].formatedName}.png',
                        monster: MonstersDatas.nat5[index],
                        isHome: false,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSizes.p12,
                      ),
                      child: Text(
                        "Monstres 4 étoiles",
                        style: GoogleFonts.nunito(fontSize: AppSizes.p24),
                      ),
                    ),
                    GridView.builder(
                      itemCount: MonstersDatas.nat4.length,
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 100,
                      ),
                      itemBuilder: (context, index) => MonstersGridItem(
                        imagePath:
                            '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/monsters/4nat/${MonstersDatas.nat4[index].formatedName}.png',
                        monster: MonstersDatas.nat4[index],
                        isHome: false,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 80,
            child: Center(
              child: SizedBox(
                height: 50,
                width: 300,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref
                        .read(monsterListProvider.notifier)
                        .addMonsters(ref.read(monsterSelectedListProvider));
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.add_rounded),
                  label: const Text("Ajouter"),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
