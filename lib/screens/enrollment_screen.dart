import 'package:flutter/material.dart';

import '../widgets/coming_soon.dart';

class EnrollmentScreen extends StatelessWidget {
  const EnrollmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonPlaceholder(
      title: 'Enrollment',
      icon: Icons.edit_note_outlined,
    );
  }
}
