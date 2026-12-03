import 'package:flutter/material.dart';

import '../services/received_image_store.dart';

class AeicDirectProgressBar extends StatelessWidget {
  const AeicDirectProgressBar({super.key, required this.entry, required this.color});
  final ReceivedImageEntry entry;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final total = entry.directTotalSteps;
    if (!entry.isOutgoing || total <= 0) return const SizedBox.shrink();
    final completed = entry.directCompletedSteps.clamp(0, total);
    return Tooltip(message: '$completed/$total',
      child: LinearProgressIndicator(
        key: ValueKey('aeic-direct-progress:${entry.streamId}'),
        value: completed / total, minHeight: 3, color: color,
        backgroundColor: color.withValues(alpha: 0.15)));
  }
}
