// lib/src/features/profile/presentation/widgets/stats_row.dart

import 'package:flutter/material.dart';
import 'stat_item.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: StatItem(
            value: '536',
            label: 'Publicaciones',
            icon: Icons.grid_on,
          ),
        ),
        Expanded(
          child: StatItem(
            value: '5790',
            label: 'Seguidores',
            icon: Icons.people_alt_outlined,
          ),
        ),
        Expanded(
          child: StatItem(
            value: '10',
            label: 'Seguidos',
            icon: Icons.person_add_alt_1_outlined,
          ),
        ),
      ],
    );
  }
}