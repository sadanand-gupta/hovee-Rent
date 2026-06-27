import 'package:flutter/material.dart';

import '../widgets/coming_soon.dart';

class RatingsScreen extends StatelessWidget {
  const RatingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonPlaceholder(
      title: 'Ratings',
      icon: Icons.people_outline,
    );
  }
}
