import 'package:flutter/material.dart';
import 'package:sw_fusion_awakening_calculator/src/localization/app_localization_context.dart';
import 'package:sw_fusion_awakening_calculator/src/widgets/app_text.dart';

/// Page 404
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: BodyText(context.loc.title404),
      ),
    );
  }
}
