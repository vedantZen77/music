import 'package:flutter/material.dart';
import 'package:music/components/premium/premium_section.dart';

class PremiumPage extends StatefulWidget {
  const PremiumPage({super.key});

  @override
  State<PremiumPage> createState() => _PremiumPageState();
}

class _PremiumPageState extends State<PremiumPage> {
  @override
  Widget build(BuildContext context) {
     return Center(
      child:PremiumPageSection(),
    );
  }
}