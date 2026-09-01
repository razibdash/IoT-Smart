import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/ads_service.dart';

class AdBannerPlaceholder extends StatelessWidget {
  final EdgeInsetsGeometry margin;

  const AdBannerPlaceholder({
    super.key,
    this.margin = const EdgeInsets.fromLTRB(16, 0, 16, 12),
  });

  @override
  Widget build(BuildContext context) {
    final showAds = context.watch<AdsService>().showAds;
    if (!showAds) return const SizedBox.shrink();

    return Container(
      margin: margin,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.campaign_outlined,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Advertisement',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.grey.shade600,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                const Text('Ad space placeholder — network not wired up yet'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
