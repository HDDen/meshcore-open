import 'package:flutter/material.dart';

import '../helpers/region_fetch_results.dart';
import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import 'mesh_ui.dart';

class RegionFetchDialog extends StatefulWidget {
  const RegionFetchDialog({super.key, required this.results,
    required this.containsRegion, required this.onAdd, required this.onAlreadyAdded});

  final RegionFetchResults results;
  final bool Function(String) containsRegion;
  final ValueChanged<String> onAdd;
  final ValueChanged<BuildContext> onAlreadyAdded;

  @override
  State<RegionFetchDialog> createState() => _RegionFetchDialogState();
}

class _RegionFetchDialogState extends State<RegionFetchDialog> {
  String _status(BuildContext context) {
    final l10n = context.l10n;
    final results = widget.results;
    return switch (results.phase) {
      RegionFetchPhase.preparing || RegionFetchPhase.discovering =>
        l10n.settings_regionFetchDiscovering,
      RegionFetchPhase.waitingForDiscovery => l10n.settings_regionFetchWaitingDiscovery(
        results.discoveredRepeaters, results.discoverySeconds,
      ),
      RegionFetchPhase.requesting => l10n.settings_regionFetchProgress(
        results.currentQuery, results.queryTotal,
      ),
      RegionFetchPhase.waitingForRegions => l10n.settings_regionFetchWaitingRegions(
        results.currentQuery, results.queryTotal,
      ),
      RegionFetchPhase.responseReceived => l10n.settings_regionFetchResponseReceived,
      RegionFetchPhase.requestTimedOut => l10n.settings_regionFetchRequestTimeout,
      RegionFetchPhase.requestFailed => results.isFetching
          ? l10n.settings_regionFetchRequestFailed
          : l10n.settings_regionFetchCompletedErrors(results.errors),
      RegionFetchPhase.completed => results.timeouts == 0
          ? l10n.settings_regionFetchCompleted
          : l10n.settings_regionFetchCompletedTimeouts(results.timeouts),
      RegionFetchPhase.noRepeaters =>
        l10n.settings_regionFetchDiscoveryEmpty(results.discoverySeconds),
      RegionFetchPhase.interrupted => l10n.settings_regionFetchInterrupted,
    };
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.results,
    builder: (context, _) {
      final l10n = context.l10n;
      final regions = widget.results.regions;
      final fetching = widget.results.isFetching;
      return AlertDialog(
        title: Text.rich(TextSpan(children: [
          TextSpan(text: l10n.settings_regionFetchRegions),
          if (fetching) const WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: EdgeInsets.only(left: 12),
              child: SizedBox(width: 20, height: 20,
                child: CircularProgressIndicator(
                  key: ValueKey('region-fetch-progress'), strokeWidth: 2,
                )),
            ),
          ),
        ])),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(_status(context), key: const ValueKey('region-fetch-status'),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              if (widget.results.queryTotal > 0) ...[
                const SizedBox(height: 4),
                Text(l10n.settings_regionFetchSummary(
                  widget.results.responses, widget.results.queryTotal, regions.length,
                  widget.results.timeouts,
                ), key: const ValueKey('region-fetch-summary'),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
              const SizedBox(height: 12),
              if (regions.isEmpty) ...[
                if (!fetching) Text(l10n.settings_regionFetchRegionsFail),
              ] else Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: regions.length,
                  itemBuilder: (context, index) {
                    final region = regions[index];
                    final exists = widget.containsRegion(region);
                    return MeshCard(
                      key: ValueKey('region-fetch-$region'),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.only(left: 14, right: 4),
                      child: Row(children: [
                        const Icon(Icons.landscape, color: MeshPalette.blue),
                        const SizedBox(width: 12),
                        Expanded(child: Text(region,
                          style: Theme.of(context).textTheme.bodyMedium,
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                        )),
                        TextButton(
                          style: exists ? TextButton.styleFrom(
                            foregroundColor: Theme.of(context).disabledColor,
                          ) : null,
                          onPressed: () {
                            if (exists) {
                              widget.onAlreadyAdded(context);
                              return;
                            }
                            widget.onAdd(region);
                            setState(() {});
                          },
                          child: Text(l10n.common_add),
                        ),
                      ]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        actions: [TextButton(
          onPressed: () => Navigator.pop(context), child: Text(l10n.common_close),
        )],
      );
    },
  );
}
