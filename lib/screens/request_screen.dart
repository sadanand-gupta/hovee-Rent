import 'package:flutter/material.dart';

import '../widgets/coming_soon.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonPlaceholder(
      title: 'Request',
      icon: Icons.description_outlined,
    );
  }
}
