import 'package:flutter/material.dart';

import '../widgets/coming_soon.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonPlaceholder(
      title: 'Plans',
      icon: Icons.confirmation_num_outlined,
    );
  }
}
