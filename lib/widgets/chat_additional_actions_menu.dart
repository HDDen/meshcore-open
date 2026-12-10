import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/theme_icons.dart';
import '../theme/mcoa_theme_style.dart';
import 'themed_icon.dart';

class ChatComposerSideAction extends StatelessWidget {
  static const double counterReserveHeight = 18;

  final Widget child;

  const ChatComposerSideAction({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: counterReserveHeight),
      child: child,
    );
  }
}

class ChatComposerSendButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final String tooltip;
  final String? semanticLabel;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double iconSize;
  final double size;

  const ChatComposerSendButton({
    super.key,
    required this.onPressed,
    required this.onLongPress,
    required this.tooltip,
    this.semanticLabel,
    this.backgroundColor,
    this.foregroundColor,
    this.iconSize = 24,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled = onPressed != null || onLongPress != null;

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel ?? tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color:
              McoaThemeStyle.of(context).colors['composer_send_background'] ??
              backgroundColor ??
              (enabled ? scheme.primary : scheme.surfaceContainerHighest),
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            onLongPress: onLongPress,
            onSecondaryTap: onLongPress,
            child: SizedBox.square(
              dimension: size,
              child: ThemedIcon(
                ThemeIconSlot.send,
                size: iconSize,
                color:
                    McoaThemeStyle.of(context).colors['composer_send_icon'] ??
                    foregroundColor ??
                    (enabled ? scheme.onPrimary : scheme.onSurfaceVariant),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatAdditionalActionsButton extends StatelessWidget {
  final bool canvasActive;
  final bool offlineMode;
  final VoidCallback onSendSelfContact;
  final VoidCallback onSendMyLocation;
  final VoidCallback onSendContact;
  final VoidCallback onPickLocationFromMap;
  final VoidCallback onOpenQuickAnswers;
  final VoidCallback? onOpenChess;
  final String Function()? chessLabelBuilder;
  final VoidCallback onSendGif;
  final VoidCallback? onSendImage;
  final bool sendImageEnabled;
  final VoidCallback? onSendIpfs;
  final VoidCallback onOpenCanvas;
  final VoidCallback onOpenMcoImageGallery;

  const ChatAdditionalActionsButton({
    super.key,
    required this.canvasActive,
    this.offlineMode = false,
    required this.onSendSelfContact,
    required this.onSendMyLocation,
    required this.onSendContact,
    required this.onPickLocationFromMap,
    required this.onOpenQuickAnswers,
    this.onOpenChess,
    this.chessLabelBuilder,
    required this.onSendGif,
    this.onSendImage,
    this.sendImageEnabled = true,
    this.onSendIpfs,
    required this.onOpenCanvas,
    required this.onOpenMcoImageGallery,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.add_circle_outline),
      color: McoaThemeStyle.of(context).colors['composer_action_icon'],
      tooltip: context.l10n.chat_additionalActions,
      onPressed: () => _showActions(context),
    );
  }

  Future<void> _showActions(BuildContext context) async {
    final navigator = Navigator.of(context);
    final hostRoute = ModalRoute.of(context);
    final route = ModalBottomSheetRoute<String>(
      capturedThemes: InheritedTheme.capture(from: context, to: navigator.context),
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      modalBarrierColor: Theme.of(context).bottomSheetTheme.modalBarrierColor ?? Colors.black54,
      isScrollControlled: true,
      builder: (sheetContext) => ChatAdditionalActionsMenu(
        canvasActive: canvasActive,
        offlineMode: offlineMode,
        onSendSelfContact: () {
          Navigator.pop(sheetContext);
          onSendSelfContact();
        },
        onSendMyLocation: () {
          Navigator.pop(sheetContext);
          onSendMyLocation();
        },
        onSendContact: () {
          Navigator.pop(sheetContext);
          onSendContact();
        },
        onPickLocationFromMap: () {
          Navigator.pop(sheetContext);
          onPickLocationFromMap();
        },
        onOpenQuickAnswers: () {
          Navigator.pop(sheetContext);
          onOpenQuickAnswers();
        },
        onSendGif: () {
          Navigator.pop(sheetContext);
          onSendGif();
        },
        onOpenChess: onOpenChess == null ? null : () => Navigator.pop(sheetContext, 'chess'),
        chessLabelBuilder: chessLabelBuilder,
        showSendImage: onSendImage != null,
        onSendImage: onSendImage == null || !sendImageEnabled
            ? null
            : () {
                Navigator.pop(sheetContext, 'aeic');
              },
        onSendIpfs: onSendIpfs == null
            ? null
            : () => Navigator.pop(sheetContext, 'ipfs'),
        onOpenCanvas: () {
          Navigator.pop(sheetContext);
          onOpenCanvas();
        },
        onOpenMcoImageGallery: () {
          Navigator.pop(sheetContext);
          onOpenMcoImageGallery();
        },
      ),
    );
    final action = await navigator.push(route);

    // iOS cannot reliably present its media picker while this bottom sheet is
    // still being dismissed. Wait for the route to finish closing first.
    await route.completed;
    // The composer may replace this button while the menu is closing. Chess
    // belongs to the chat route, so its callback uses that route's context.
    if (action == 'chess') {
      if (navigator.mounted && hostRoute?.isCurrent != false) {
        onOpenChess?.call();
      }
      return;
    }
    if (!context.mounted) return;
    if (action == 'aeic') onSendImage?.call();
    if (action == 'ipfs') onSendIpfs?.call();
  }
}

class ChatAdditionalActionsMenu extends StatelessWidget {
  final bool canvasActive;
  final bool offlineMode;
  final VoidCallback onSendSelfContact;
  final VoidCallback onSendMyLocation;
  final VoidCallback onSendContact;
  final VoidCallback onPickLocationFromMap;
  final VoidCallback onOpenQuickAnswers;
  final VoidCallback? onOpenChess;
  final String Function()? chessLabelBuilder;
  final VoidCallback onSendGif;
  final bool showSendImage;
  final VoidCallback? onSendIpfs;
  final VoidCallback? onSendImage;
  final VoidCallback onOpenCanvas;
  final VoidCallback onOpenMcoImageGallery;

  const ChatAdditionalActionsMenu({
    super.key,
    required this.canvasActive,
    this.offlineMode = false,
    required this.onSendSelfContact,
    required this.onSendMyLocation,
    required this.onSendContact,
    required this.onPickLocationFromMap,
    required this.onOpenQuickAnswers,
    this.onOpenChess,
    this.chessLabelBuilder,
    required this.onSendGif,
    this.showSendImage = false,
    this.onSendIpfs,
    this.onSendImage,
    required this.onOpenCanvas,
    required this.onOpenMcoImageGallery,
  });

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * 0.75;

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!offlineMode) ...[
                  ListTile(
                    leading: const Icon(Icons.badge_outlined),
                    title: Text(context.l10n.chat_sendSelfContact),
                    onTap: onSendSelfContact,
                  ),
                  ListTile(
                    leading: const Icon(Icons.contact_page_outlined),
                    title: Text(context.l10n.chat_sendContact),
                    onTap: onSendContact,
                  ),
                  ListTile(
                    leading: const Icon(Icons.my_location),
                    title: Text(context.l10n.chat_myLocation),
                    onTap: onSendMyLocation,
                  ),
                  ListTile(
                    leading: const Icon(Icons.add_location_alt_outlined),
                    title: Text(context.l10n.chat_locationFromMap),
                    onTap: onPickLocationFromMap,
                  ),
                  ListTile(
                    leading: const Icon(Icons.quickreply_outlined),
                    title: Text(context.l10n.settings_quickAnswersTitle),
                    onTap: onOpenQuickAnswers,
                  ),
                  if (onOpenChess != null)
                    ListTile(
                      leading: const Icon(Icons.sports_esports_outlined),
                      title: Text(chessLabelBuilder?.call() ?? context.l10n.chess_menuGames),
                      onTap: offlineMode ? null : onOpenChess,
                    ),
                  ListTile(
                    leading: const Icon(Icons.gif_box_outlined),
                    title: Text(context.l10n.chat_sendGif),
                    onTap: onSendGif,
                  ),
                  if (showSendImage)
                    ListTile(
                      leading: const Icon(Icons.image_outlined),
                      title: Text(context.l10n.chat_sendImage),
                      onTap: onSendImage,
                    ),
                ],
                if (!offlineMode && onSendIpfs != null)
                  ListTile(
                    leading: const Icon(Icons.cloud_upload_outlined),
                    title: Text(context.l10n.chat_sendImageIpfs),
                    onTap: onSendIpfs,
                  ),
                if (canvasActive) ...[
                  ListTile(
                    leading: const Icon(Icons.brush_outlined),
                    title: Text(context.l10n.chat_canvas),
                    onTap: onOpenCanvas,
                  ),
                  ListTile(
                    leading: const Icon(Icons.photo_library_outlined),
                    title: Text(context.l10n.chat_MCOimgOpenGallery),
                    onTap: onOpenMcoImageGallery,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
