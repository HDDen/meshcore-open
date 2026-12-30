import 'dart:typed_data';

import 'package:flutter/material.dart';

export 'contact_action_contract.dart';
export 'mco_t0.dart';
export 'mco_e0.dart';
export 'mco_e3.dart';
export 'mco_f0.dart';
export 'mco_g0.dart';

import 'contact_action_contract.dart';

class McoBatteryChemistryProfile {
  const McoBatteryChemistryProfile({
    required this.id,
    required this.label,
    required this.minVolts,
    required this.maxVolts,
  });

  final String id;
  final String label;
  final double minVolts;
  final double maxVolts;
}

class SettingsSectionsService extends ChangeNotifier {
  void mcoY9(String? a) {}

  Future<void> initialize() async {}

  Map<String, Object?> mcoB0() => const {};
  Future<void> mcoB1(Map<String, Object?> a) async {}

  void attachDiagnosticLogger(
    void Function(String message) sink, {
    bool Function(String message, String tag, String level)? diagnostics,
  }) {}

  String? licenseManagementTitle(BuildContext context) => null;

  void openLicenseManagement(BuildContext context) {}

  Future<void> resetLicenseIdentity() async {}

  bool get useMService => false;

  bool get applyMService => false;

  bool get legacySenderBlockerEnabled => false;
  bool get legacyOfflineEnabled => false;

  // Public builds never supply a proxy TCP reason to the iOS execution policy.
  bool get companionProxyEnabled => false;
  bool get companionProxySupported => false;
  bool get allowsCompanionProxy => false;
  bool get allowsCompanionProxyTcp => false;
  bool get allowsCompanionProxyBle => false;
  bool get companionProxyTcpEnabled => false;
  bool get companionProxyBleEnabled => false;

  String? get companionProxyError => null;

  Future<void> setCompanionProxyEnabled(
    bool enabled, {
    bool waitForBle = false,
  }) async {}
  Future<void> setCompanionProxyTcpEnabled(bool enabled) async {}
  Future<void> setCompanionProxyBleEnabled(bool enabled) async {}

  bool get companionProxyRunning => false;
  bool get companionProxyBleRunning => false;

  void setBlePeripheralLatency(String mode) {}

  Widget? blePeripheralPowerSettings(BuildContext context, {
    required String mode,
    ValueChanged<String>? onChanged,
  }) => null;

  bool get allowsRestrictedMapBulkDownload => false;

  Future<bool> authorizeRestrictedMapBulkDownload() async => false;

  void setLicenseExpiryNotifier({
    required Locale Function() locale,
    required Future<bool> Function(String title, String body) notify,
  }) {}

  bool get allowsLocateRepeaters => false;

  Future<bool> authorizeLocateRepeaters() async => false;

  bool get locateUnknownRepeatersEnabled => false;

  int get licenseStatusRevision => 0;

  int get locateRepeaterRecalculateRequests => 0;

  Future<void> setLocateUnknownRepeatersEnabled(bool value) async {}

  void requestLocateRepeaterRecalculation() {}

  Future<List<McoEstimatedContactLocation>> calculateLocatedRepeaterEstimates({
    required Iterable<McoContactLocationCandidate> candidates,
    required List<McoContactActionMessage> records,
    required List<McoContactActionNode> nodes,
    bool Function()? isCancelled,
  }) async =>
      const [];

  Duration get unknownRepeaterLookback => Duration.zero;

  Future<List<McoEstimatedContactLocation>?> calculateUnknownRepeaterEstimates({
    required List<McoContactActionMessage> records,
    required List<McoContactActionNode> nodes,
    required Iterable<List<int>> knownPublicKeys,
    required int contactType,
    bool Function()? isCancelled,
  }) async =>
      null;

  String? unknownRepeaterDescription(BuildContext context, String prefix) =>
      null;

  void mcoX0({
    required Future<void> Function(Uint8List) a,
    required void Function(Uint8List, String?) b,
    required bool Function() c,
    required Future<void> Function() d,
    required Object Function() e,
    required Object? Function(int, Uint8List) f,
    required Object? Function(String, int) g,
    Future<void> Function()? h,
    Uint8List? Function(Uint8List, Uint8List)? i,
    String Function()? j,
  }) {}

  Future<void> mcoX1(Uint8List a, Future<void> Function() b) => b();

  void mcoQ0({
    required ({Object a, String b, bool c, bool? d, bool e, int? f}) Function() a,
    required Future<void> Function(Uint8List, int, bool Function()) b,
    required int? Function(int) c,
    required bool Function(Uint8List) d,
    ({bool complete, Uint8List? plaintext}) Function(int, Uint8List)? e,
    Iterable<String> Function()? f,
    int Function(String, int, Uint8List)? g,
    Future<bool> Function(bool Function())? h,
    void Function()? i,
    Uint8List? Function(Uint8List)? j,
    String? Function(Uint8List)? k,
    List<({String a, String b})> Function()? l,
    List<Map<String, String>> Function()? m,
    void Function() Function(void Function())? n,
    Future<bool> Function(Uint8List, bool Function())? o,
    void Function() Function(void Function())? p,
    Future<({bool? a, String? b})?> Function(Uint8List, List<String>)? q,
    List<String> Function(String)? r,
    ({bool a, Uint8List? b}) Function(Uint8List, List<Uint8List>)? s,
    int Function()? t,
    Widget Function(List<int>, int)? u,
    List<({List<int> a, String b, int c})> Function()? v,
    List<({List<int> a, String b, int c})> Function()? w,
  }) {}

  ({String a, IconData b, bool c, bool d, Future<void> Function() e,
    Future<void> Function(BuildContext) f})? mcoY0(BuildContext a) => null;

  void mcoY7(String Function(String) a) {}

  int? get mcoY5 => null;

  bool get mcoZ0 => false;
  Future<bool> mcoZ1() async => false;
  ({Uint8List a, void Function() b})? mcoZ7(Uint8List a, int b, bool c) => null;
  void mcoZ5() {}
  ({int a, int b, int c})? mcoZ6(int a, bool b) => null;
  ({Uint8List a, void Function() b})? mcoZ2(Uint8List a, {
    required int b, required String c, required int d, required Uint8List e,
    required String f, required bool g, required bool h, required bool i,
    required Uint8List Function(Uint8List, Uint8List) j,
    required int Function(String, int, Uint8List) k,
  }) => null;
  ({Uint8List a, Uint8List b, void Function() c, void Function() d})? mcoZ3({
    required String a, required Uint8List b, required Uint8List c,
    required Uint8List d, required int e, required int f, required Uint8List g,
    required String h, required int i, required bool Function() j,
    required Uint8List Function(Uint8List, Uint8List) k,
    required int Function(String, int, Uint8List) l, required int? Function(int) m,
  }) => null;
  ({Uint8List a, int b, int? c})? mcoZ4(String a, Uint8List b,
      Uint8List? Function(Uint8List, Uint8List) c) => null;

  ({String a, IconData b, bool c, bool d, Future<void> Function() e,
    Future<void> Function(BuildContext) f})? mcoY2(BuildContext a) => null;

  String mcoQ1(int a) => '';

  Future<void> mcoY1(BuildContext a) async {}

  void mcoQ2(int a) {}

  void mcoQ3(String a, Uint8List b, {String? c, Uint8List? Function(int)? d,
    Uint8List? Function(Uint8List)? e, Uint8List Function(Uint8List, Uint8List)? f}) {}

  void mcoX2(Uint8List a) {}

  void mcoX3(bool a) {}

  bool tryEnServ(String input) => false;

  void onAboutDialogDismissed(BuildContext context) {}

  void setDeviceRawVars(Map<String, String>? vars, {String? raw}) {}

  void setDeviceVarsRequester(Future<void> Function()? requester) {}

  void setUiContextProvider(BuildContext? Function()? provider) {}

  void setActiveDeviceKey(String? publicKeyHex) {}

  void setBatteryProfileApplier(
    Future<void> Function(
      String deviceKey,
      String chemistry,
      double minVolts,
      double maxVolts,
    )?
    applier,
  ) {}

  List<McoBatteryChemistryProfile> batteryChemistryProfilesForDevice(
    String? deviceKey, {
    BuildContext? context,
  }) => const [];

  bool get southFrameFragmentsEnabled => false;

  List<LocalizationsDelegate<dynamic>> get localizationsDelegates =>
      const <LocalizationsDelegate<dynamic>>[];

  List<Widget> modSettingsSections(BuildContext context, {List<String> a = const []}) => const [];

  List<Widget> contactActionTiles(
    BuildContext sheetContext, {
    required BuildContext navigatorContext,
    required String contactName,
    required int contactType,
    required String contactKeyHex,
    required int? spreadingFactor,
    required McoContactActionLoader loadRecords,
    required McoContactActionNodeLoader loadNodes,
    required McoContactActionTraceOpener openTrace,
    required McoContactActionEstimateOpener openEstimate,
  }) => const [];

  List<PopupMenuEntry<dynamic>> contactHeaderActionItems(
    BuildContext menuContext, {
    required BuildContext navigatorContext,
    required int? spreadingFactor,
    required McoContactActionLoader loadRecords,
    required McoContactActionNodeLoader loadNodes,
    required McoContactActionTraceOpener openTrace,
    required McoContactActionEstimateOpener openEstimate,
  }) => const [];
}
