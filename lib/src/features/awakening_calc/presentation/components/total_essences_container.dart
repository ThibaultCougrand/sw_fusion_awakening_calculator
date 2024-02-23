import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sw_fusion_awakening_calculator/src/constants/app_sizes.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/application/providers/awakening_calc_providers.dart';

class TotalEssencesContainer extends ConsumerWidget {
  const TotalEssencesContainer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalEssences = ref.watch(totalEssencesProvider);
    return Container(
      margin: const EdgeInsets.all(AppSizes.p48),
      padding: const EdgeInsets.all(AppSizes.p32),
      constraints: const BoxConstraints(maxWidth: 600),
      height: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            offset: Offset(0, 4),
            spreadRadius: 1,
            blurRadius: 10,
          )
        ],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/little_magic.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.litMagic}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/medium_magic.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.medMagic}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/big_magic.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.bigMagic}'),
                    ],
                  ),
                ],
              ),
              gapW24,
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/little_fire.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.litFire}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/medium_fire.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.medFire}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/big_fire.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.bigFire}'),
                    ],
                  ),
                ],
              ),
              gapW24,
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/little_water.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.litWater}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/medium_water.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.medWater}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/big_water.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.bigWater}'),
                    ],
                  ),
                ],
              ),
              gapW24,
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/little_wind.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.litWind}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/medium_wind.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.medWind}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/big_wind.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.bigWind}'),
                    ],
                  ),
                ],
              ),
              gapW24,
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/little_light.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.litLight}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/medium_light.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.medLight}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/big_light.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.bigLight}'),
                    ],
                  ),
                ],
              ),
              gapW24,
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/little_dark.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.litDark}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/medium_dark.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.medDark}'),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        '${(kDebugMode && kIsWeb) ? "" : "assets/"}images/essences/big_dark.jpg',
                        cacheHeight: 30,
                        cacheWidth: 30,
                      ),
                      gapW8,
                      Text('x${totalEssences.bigDark}'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
