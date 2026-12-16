import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/composer_text_builder.dart';
import 'meshseq_codec.dart';
import 'meshseq_message.dart';

/// Local listening only. Never submits, rewrites, or clears the draft.
class MeshseqDraftPreview extends StatelessWidget {
  const MeshseqDraftPreview({super.key, required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => ComposerTextBuilder(
    controller: controller,
    builder: (context, text) {
      if (!MeshseqCodec.contains(text)) { return const SizedBox.shrink(); }
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Align(alignment: AlignmentDirectional.centerStart,
          child: ConstrainedBox(constraints: const BoxConstraints(maxHeight: 160),
            child: SingleChildScrollView(child: Column(
              mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppLocalizations.of(context).meshseq_draftPreview,
                  style: Theme.of(context).textTheme.labelMedium),
                MeshseqMessage(text: text, showPacketSize: false, expandWidth: true,
                  style: Theme.of(context).textTheme.bodyMedium ?? const TextStyle(fontSize: 14),
                  proseBuilder: (_) => const SizedBox.shrink()),
              ],
            )),
          ),
        ),
      );
    },
  );
}
