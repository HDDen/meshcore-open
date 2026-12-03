import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../screens/map_screen.dart';

typedef PathEditorMapPicker = Future<Uint8List?> Function(
    BuildContext context, Uint8List initialPath, int hashWidth);

Future<Uint8List?> pickEditorPathOnMap(BuildContext context,
    Uint8List initialPath, int hashWidth) => Navigator.of(context).push<Uint8List>(
  MaterialPageRoute<Uint8List>(builder: (_) => MapScreen(
    routePickerMode: true,
    initialTracePath: Uint8List.fromList(initialPath),
    initialTraceHashByteWidth: hashWidth,
    initializeInitialTraceViewport: true,
  )),
);
