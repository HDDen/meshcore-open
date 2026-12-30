import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mco_service/mco_service.dart';
import 'package:meshcore_open/helpers/path_helper.dart';
import 'package:meshcore_open/screens/path_trace_map.dart';
import 'package:meshcore_open/widgets/app_bar.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/connection_menu_state.dart';
import '../widgets/connect_sheet.dart';
import '../connector/meshcore_protocol.dart';
import '../l10n/l10n.dart';
import '../models/app_settings.dart';
import '../models/channel.dart';
import '../models/map_path_trace_draft.dart';
import '../models/channel_message.dart';
import '../models/contact.dart';
import '../helpers/remove_contact_action.dart';
import '../models/message.dart';
import '../models/path_history.dart';
import '../l10n/contact_localization.dart';
import '../services/app_settings_service.dart';
import '../services/path_history_service.dart';
import '../services/map_marker_service.dart';
import '../services/map_tile_cache_service.dart';
import '../services/telemetry_location_request.dart';
import '../widgets/contact_location_request_button.dart';
import '../widgets/edge_swipe_pop.dart';
import '../services/network_map/network_map_api_client.dart';
import '../services/network_map/network_map_availability.dart';
import '../helpers/marker_message.dart';
import '../helpers/wardrive_background_requirements.dart';
import '../services/wardrive_service.dart';
import '../services/wardrive_sample_store.dart';
import '../services/wardrive_upload_service.dart';
import '../services/ui_view_state_service.dart';
import '../storage/contact_location_estimate_store.dart';
import '../storage/prefs_manager.dart';
import '../utils/contact_search.dart';
import '../utils/app_route_observer.dart';
import '../utils/disconnect_navigation_mixin.dart';
import '../utils/dialog_utils.dart' show showDisconnectDialog;
import '../utils/route_transitions.dart';
import '../helpers/blocked_senders.dart';
import '../helpers/channel_marker_styles.dart';
import '../helpers/contact_action_data_helper.dart';
import '../helpers/coordinate_text.dart';
import '../helpers/estimated_repeater_map.dart';
import '../helpers/mcmp_app_codec.dart';
import '../helpers/map_location_helper.dart';
import '../helpers/map_session_zoom.dart';
import '../helpers/network_map_filters.dart';
import '../helpers/mco_f1.dart';
import '../helpers/last_value_memo.dart';
import '../helpers/neighbor_map_focus.dart';
import '../helpers/wardrive_coverage_helper.dart';
import '../helpers/shared_marker_deletions.dart';
import '../widgets/channel_marker_settings_sheet.dart';
import '../widgets/quick_switch_bar.dart';
import '../widgets/path_trace_controls.dart';
import '../widgets/map_action_buttons_layer.dart';
import '../widgets/map_poi_cluster.dart';
import '../widgets/coincident_repeater_marker_layer.dart';
import '../widgets/marker_label_dialog.dart';
import '../widgets/network_map_online_layer.dart';
import '../widgets/popup_menu_row.dart';
import '../widgets/sync_progress_overlay.dart';
import '../widgets/wardrive_status_panel.dart';
import '../icons/los_icon.dart';
import 'channels_screen.dart';
import 'chat_screen.dart';
import 'contacts_screen.dart';
// import 'manual_path_trace_screen.dart';
import '../theme/mesh_theme.dart';
import '../theme/theme_icons.dart';
import '../widgets/themed_icon.dart';
import '../widgets/mcmp_signature_badge.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/node_info_sheet.dart';
import '../widgets/node_memory_prompt.dart';
import '../widgets/repeater_login_dialog.dart';
import '../widgets/repeater_options_sheet.dart';
import '../widgets/set_my_location_dialog.dart';
import 'repeater_hub_screen.dart';
import 'settings_screen.dart';
import 'line_of_sight_map_screen.dart';
import 'region_management_screen.dart';

class MapScreen extends StatefulWidget {
  final LatLng? highlightPosition;
  final String? highlightLabel;
  final String? highlightMarkerKey;
  final double highlightZoom;
  final NeighborMapFocus? neighborFocus;
  final bool highlightAsEstimate;
  final List<LatLng> highlightLinks;
  final Uint8List? initialTracePath;
  final bool routePickerMode;
  final int? initialTraceHashByteWidth;
  final Contact? regionRequestTarget;

  /// Resolves a local trace origin and fits the initially supplied route.
  final bool initializeInitialTraceViewport;

  /// Draws the red pin at [highlightPosition]. Turned off when the position is
  /// only there to centre the map on something the map already draws itself —
  /// a node of its own — where a second pin underneath says nothing.
  final bool showHighlightPin;
  final bool hideBackButton;
  final bool locationPickerMode;

  const MapScreen({
    super.key,
    this.highlightPosition,
    this.highlightLabel,
    this.highlightMarkerKey,
    this.highlightZoom = 15.0,
    this.neighborFocus,
    this.highlightAsEstimate = false,
    this.highlightLinks = const [],
    this.initialTracePath,
    this.routePickerMode = false,
    this.initialTraceHashByteWidth,
    this.regionRequestTarget,
    this.initializeInitialTraceViewport = false,
    this.showHighlightPin = true,
    this.hideBackButton = false,
    this.locationPickerMode = false,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen>
    with DisconnectNavigationMixin, RouteAware {
  // Zoom level at which node labels start to appear
  static const double _labelZoomThreshold = 14.0;
  // Below this zoom, nearby nodes collapse into clusters.
  static const double _clusterOffZoom = 12.5;
  static const double _mapMinZoom = 2.0;
  static const double _mapMaxZoom = 18.0;
  static LatLng? _sessionCenter;

  bool get _usesMainMapCenterMemory =>
      !widget.locationPickerMode &&
      !widget.routePickerMode &&
      widget.highlightPosition == null &&
      widget.neighborFocus == null &&
      (widget.initialTracePath == null || widget.initialTracePath!.isEmpty);
  static const double _wardrivePanelBottomInset = 16.0;
  static const Duration _wardriveDiscoveryRetryDelay = Duration(seconds: 10);
  static const String _nodeFiltersExpandedKey =
      'map_node_filters_expanded_v1';

  final MapController _mapController = MapController();
  final GlobalKey _mapBodyKey = GlobalKey();
  final GlobalKey _wardrivePanelKey = GlobalKey();
  final GlobalKey _pathTracePanelKey = GlobalKey();
  final MapMarkerService _markerService = MapMarkerService();
  /// Created on first use, which the disabled network map never makes.
  late final NetworkMapOnlineController _online = NetworkMapOnlineController();
  late final AppSettingsService _onlineSettings =
      context.read<AppSettingsService>();
  late bool _showOnlineLinks;
  final ContactLocationEstimateStore _contactLocationEstimateStore =
      ContactLocationEstimateStore();
  late final ChannelMarkerStyles _channelMarkerStyles = ChannelMarkerStyles(
    onChanged: () {
      if (mounted) setState(() {});
    },
  );
  final WardriveUploadService _wardriveUploadService = WardriveUploadService();
  /// Marker ids hidden or removed locally, each with the moment it happened.
  ///
  /// A marker id carries no position, so the same caption shared again later
  /// is the same id. Both sets therefore cover markers **older than the
  /// action** — the rule a `del:` command already follows — instead of
  /// suppressing every future pin that reuses the caption. Hiding lasts for
  /// the session; removing is persisted.
  final Map<String, DateTime> _hiddenMarkerIds = {};
  Map<String, DateTime> _removedMarkerIds = {};
  bool _isBuildingPathTrace = false;
  bool _pathTracePanelCollapsed = false;
  bool _traceDraftRestored = false;
  bool _traceReturnPath = true;
  int? _pathTraceHashWidth;
  // Region requests and route pickers keep the ordinary map draft intact.
  late final MapPathTraceDraft _traceDraft = (widget.regionRequestTarget != null || widget.routePickerMode)
      ? MapPathTraceDraft()
      : context.read<UiViewStateService>().mapPathTrace;
  Contact? _regionRequestTarget;
  bool _isSelectingPoi = false;
  bool _hasInitializedMap = false;
  bool _removedMarkersLoaded = false;
  final List<int> _pathTrace = [];
  final List<int> _pathTraceHopWidths = [];
  final List<Contact> _pathTraceContacts = [];
  final List<LatLng> _points = [];
  final List<bool> _pathTraceSegmentEstimated = [];
  final Map<String, LatLng> _pathTracePositionOverrides = {};
  final List<Polyline> _polylines = [];
  OverlayEntry? _mapSnackBarOverlay;
  Timer? _mapSnackBarOverlayTimer;
  // Start point of the trace (self position), kept so the auxiliary map state
  // can be rebuilt after a manual edit of the hop list.
  LatLng? _pathTraceStart;
  Future<LatLng?>? _preferredMapLocationFuture;
  LatLng? _preferredMapLocation;
  bool _mapLocationResolutionStarted = false;
  bool _mapLocationResolutionReady = false;
  bool _alwaysRequestMapLocation = false;
  bool _initialTraceViewportReady = false;
  bool _initialTraceViewportFitted = false;
  final TextEditingController _pathEditController = TextEditingController();
  final FocusNode _pathEditFocus = FocusNode();
  bool _mapControlsCollapsed = true;
  bool _statsExpanded = false;
  McoF0? _mcoF0;
  List<McoF1> _mcoF4 = const [];
  bool _mcoF6 = false;
  void _mcoF5() { if (mounted) { setState(() {}); } }
  bool _showNodeLabels = true;
  double _zoom = 10.0;
  String? _selectedKey;
  TelemetryLocationRequest? _locationRequest;
  String? _locatingKey;
  LatLng? _selectedGuessPos;
  _Freshness _freshness = _Freshness.all;
  bool _nodeFiltersExpanded = true;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  String _searchQuery = '';
  bool _wardrivePanelCollapsed = false;
  List<_GuessedLocation> _cachedGuessedLocations = [];
  int? _guessedLocationsCacheKey;
  bool _locatedRepeaterRefreshBusy = false;
  String _locatedRepeaterRefreshKey = '';
  int _seenLocatedRepeaterRecalculateRequest = 0;
  List<McoEstimatedContactLocation> _locatedRepeaterEstimates = const [];
  List<McoEstimatedContactLocation> _prefixRepeaterEstimates = const [];
  // A press of "recalculate" starts one search for prefix-only repeaters in the
  // whole app, not one per map screen that is opened afterwards.
  static int _handledPrefixRepeaterSearchRequest = 0;
  // The estimated repeater whose links are drawn, by the key its estimate is
  // stored under. Kept as a key so the rays follow a recalculation.
  String? _estimateLinksKey;
  int? _sharedMarkersCacheSignature;
  Locale? _sharedMarkersCacheLocale;
  List<_SharedMarker> _cachedSharedMarkers = const [];
  _NodeMarkersCacheKey? _nodeMarkersCacheKey;
  List<Marker> _cachedNodeMarkers = const [];
  WardriveService? _wardriveService;
  VoidCallback? _wardriveServiceListener;
  PageRoute<dynamic>? _observedRoute;
  bool _isCurrentRouteActive = false;
  // The tree the last build produced, handed back while another page covers
  // the map, so a notification then costs nothing; didPopNext builds anew.
  Widget? _lastBuiltBody;
  // The search field rebuilds the map through _searchQuery; it waits for
  // the typing to pause.
  Timer? _searchDebounce;
  // Online/recent status is derived from DateTime.now(); rebuild once a
  // minute so markers age even when the connector stays quiet.
  Timer? _ageTimer;
  static const Duration _searchDelay = Duration(milliseconds: 300);
  // Derivations of the wardrive samples, kept while the samples list and the
  // settings they read stay: the service builds a new list at every change
  // of the samples or of the ignore list, so the list itself is the version.
  final LastValueMemo<
    (List<WardriveSample>, String?, int?, int),
    List<WardriveSample>
  >
  _selectedCoverageMemo = LastValueMemo();
  final LastValueMemo<(List<WardriveSample>, int), List<Polygon>>
  _coveragePolygonsMemo = LastValueMemo();
  final LastValueMemo<(List<WardriveSample>, int), List<WardriveSample>>
  _repeaterCoverageMemo = LastValueMemo();
  final LastValueMemo<(List<WardriveSample>, int), List<Polygon>>
  _repeaterPolygonsMemo = LastValueMemo();
  final LastValueMemo<List<WardriveSample>, List<LatLng>> _samplePointsMemo =
      LastValueMemo();
  bool _wardriveScreenWakelockActive = false;
  DateTime? _wardriveDiscoveryRetryAt;
  DateTime? _lastFollowedWardriveLocationAt;
  // Non-null means the map is showing responders for a tapped coverage block
  // instead of the latest live discovery request.
  String? _selectedWardriveCoverageHash;
  int? _selectedWardriveCoveragePrecision;
  final Set<String> _wardriveCoverageRepeaterKeys = {};

  void _onOnlineChanged() {
    if (mounted) setState(() {});
  }

  bool _showsOnline(MapSourceOption source) => source != MapSourceOption.local;

  void _requestOnlineData() {
    try {
      _online.requestBounds(
        _mapController.camera.visibleBounds,
        fetchLinks: _onlineSettings.settings.mapShowOnlineLinks,
      );
    } catch (_) {
      // Camera not ready yet; onMapReady requests once it is.
    }
  }

  void _onOnlineSettingsChanged() {
    final showLinks = _onlineSettings.settings.mapShowOnlineLinks;
    if (_showOnlineLinks == showLinks) return;
    _showOnlineLinks = showLinks;
    if (_showsOnline(context.read<UiViewStateService>().mapSource)) {
      _requestOnlineData();
    }
  }

  void _setMapSource(MapSourceOption source) {
    context.read<UiViewStateService>().setMapSource(source);
    if (_showsOnline(source)) {
      _requestOnlineData();
    } else {
      _online.cancel();
    }
  }

  void _showOnlineRepeater(
    BuildContext context,
    MeshCoreConnector connector,
    NetworkMapRepeater repeater,
  ) {
    showNetworkMapRepeaterSheet(
      context,
      connector: connector,
      repeater: repeater,
      onManage: (contact) => contact.type == advTypeRoom
          ? _showRoomLogin(context, contact)
          : _showRepeaterLogin(context, contact),
    );
  }

  @override
  void initState() {
    super.initState();
    _regionRequestTarget = widget.regionRequestTarget;
    _mcoF0 = mcoF0();
    _mcoF0?.addListener(_mcoF5);
    unawaited(_mcoF0?.a());
    _nodeFiltersExpanded =
        PrefsManager.instance.getBool(_nodeFiltersExpandedKey) ?? true;
    _loadRemovedMarkers();
    if (networkMapAvailable) {
      _online.addListener(_onOnlineChanged);
      _showOnlineLinks = _onlineSettings.settings.mapShowOnlineLinks;
      _onlineSettings.addListener(_onOnlineSettingsChanged);
    }
    _ageTimer = Timer.periodic(const Duration(seconds: 60), (_) {
      if (mounted) setState(() {});
    });
    _pathEditFocus.addListener(() {
      if (!_pathEditFocus.hasFocus) _commitPathEdit();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final connector = context.read<MeshCoreConnector>();
        connector.getChannels();
        final initialTrace = widget.initialTracePath;
        if (widget.routePickerMode || (initialTrace != null && initialTrace.isNotEmpty)) {
          unawaited(_initializeInitialTrace(connector, initialTrace ?? Uint8List(0)));
        }
        if (widget.highlightPosition != null && widget.highlightLinks.isEmpty) {
          _mapController.move(
            widget.highlightPosition!,
            MapSessionZoom.resolve(
              widget.highlightZoom,
              minZoom: _mapMinZoom,
              maxZoom: _mapMaxZoom,
            ),
          );
        }
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_mapLocationResolutionStarted) {
      _mapLocationResolutionStarted = true;
      _alwaysRequestMapLocation = context
          .read<AppSettingsService>()
          .settings
          .alwaysRequestMapLocation;
      _preferredMapLocationFuture = MapLocationHelper.resolveForScreen(
        context,
        enabled: _alwaysRequestMapLocation,
        wardrive: context.read<WardriveService>(),
        connector: context.read<MeshCoreConnector>(),
      );
      unawaited(_applyPreferredMapLocation());
    }
    _restorePathTraceDraft();
    final route = ModalRoute.of(context);
    if (route is PageRoute<dynamic> && _observedRoute != route) {
      if (_observedRoute != null) {
        appRouteObserver.unsubscribe(this);
      }
      _observedRoute = route;
      _isCurrentRouteActive = route.isCurrent;
      appRouteObserver.subscribe(this, route);
    }
    final wardriveService = context.read<WardriveService>();
    if (_wardriveService != wardriveService) {
      if (_wardriveServiceListener != null) {
        _wardriveService?.removeListener(_wardriveServiceListener!);
      }
      _wardriveService = wardriveService;
      _wardriveServiceListener = () {
        _syncWardriveScreenWakelock();
        _syncWardriveFollowMe();
        if (mounted) {
          setState(() {});
        }
      };
      wardriveService.addListener(_wardriveServiceListener!);
    }
    _syncWardriveScreenWakelock();
    _syncWardriveFollowMe();
  }

  @override
  void dispose() {
    _locationRequest?.cancel();
    _mcoF0?.removeListener(_mcoF5);
    _mcoF0?.dispose();
    appRouteObserver.unsubscribe(this);
    _removeMapSnackBarOverlay();
    _searchDebounce?.cancel();
    _ageTimer?.cancel();
    if (networkMapAvailable) {
      _online.removeListener(_onOnlineChanged);
      _onlineSettings.removeListener(_onOnlineSettingsChanged);
      _online.dispose();
    }
    _searchController.dispose();
    _searchFocus.dispose();
    _pathEditController.dispose();
    _pathEditFocus.dispose();
    _disableWardriveScreenWakelock();
    if (_wardriveServiceListener != null) {
      _wardriveService?.removeListener(_wardriveServiceListener!);
    }
    _wardriveService?.clearMapState();
    super.dispose();
  }

  _NodeAge _ageOf(Contact contact) {
    final d = DateTime.now().difference(contact.lastHeard);
    if (d.inMinutes <= 60) return _NodeAge.online;
    if (d.inHours <= 24) return _NodeAge.recent;
    return _NodeAge.stale;
  }

  void _selectNode(Contact contact, {LatLng? guessedPosition}) {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedKey = contact.publicKeyHex;
      _selectedGuessPos = guessedPosition;
      _searchDebounce?.cancel();
      _searchQuery = '';
      _searchController.clear();
      _searchFocus.unfocus();
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedKey = null;
      _selectedGuessPos = null;
    });
  }

  @override
  void didPush() {
    _isCurrentRouteActive = true;
    _syncWardriveScreenWakelock();
    _syncWardriveFollowMe();
  }

  @override
  void didPopNext() {
    _isCurrentRouteActive = true;
    // Whatever changed while another page covered the map is built now.
    if (mounted) setState(() {});
    _syncWardriveScreenWakelock();
    _syncWardriveFollowMe();
    final zoom = MapSessionZoom.value;
    if (zoom != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final camera = _mapController.camera;
        final target = zoom.clamp(_mapMinZoom, _mapMaxZoom).toDouble();
        if ((camera.zoom - target).abs() > 0.001) {
          _mapController.move(camera.center, target);
        }
      });
    }
  }

  @override
  void didPushNext() {
    _locationRequest?.cancel();
    _isCurrentRouteActive = false;
    _syncWardriveScreenWakelock();
  }

  @override
  void didPop() {
    _locationRequest?.cancel();
    _isCurrentRouteActive = false;
    _syncWardriveScreenWakelock();
  }

  void _syncWardriveScreenWakelock() {
    final wardrive = _wardriveService;
    final shouldEnable =
        _isCurrentRouteActive &&
        (wardrive?.isRunning ?? false) &&
        (wardrive?.screenWakelockEnabled ?? false);
    if (_wardriveScreenWakelockActive == shouldEnable) return;
    _wardriveScreenWakelockActive = shouldEnable;
    // Wakelock is screen-local: wardrive may keep running in background, but
    // the display is kept awake only while the map route is actually visible.
    final action = shouldEnable
        ? WakelockPlus.enable()
        : WakelockPlus.disable();
    unawaited(action.catchError((_) {}));
  }

  void _disableWardriveScreenWakelock() {
    if (!_wardriveScreenWakelockActive) return;
    _wardriveScreenWakelockActive = false;
    unawaited(WakelockPlus.disable().catchError((_) {}));
  }

  void _syncWardriveFollowMe({bool force = false}) {
    final wardrive = _wardriveService;
    final locationAt = wardrive?.lastPhoneLocationAt;
    final latitude = wardrive?.lastPhoneLatitude;
    final longitude = wardrive?.lastPhoneLongitude;
    if (!_isCurrentRouteActive ||
        !(wardrive?.isRunning ?? false) ||
        !(wardrive?.followMeEnabled ?? false) ||
        locationAt == null ||
        latitude == null ||
        longitude == null) {
      return;
    }
    if (!force && _lastFollowedWardriveLocationAt == locationAt) return;
    _lastFollowedWardriveLocationAt = locationAt;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final currentWardrive = _wardriveService;
      if (!_isCurrentRouteActive ||
          !(currentWardrive?.isRunning ?? false) ||
          !(currentWardrive?.followMeEnabled ?? false)) {
        return;
      }
      _moveMapToWardrivePoint(LatLng(latitude, longitude));
    });
  }

  Future<void> _loadRemovedMarkers() async {
    final ids = await _markerService.loadRemovedIds();
    if (!mounted) return;
    setState(() {
      _removedMarkerIds = ids;
      _removedMarkersLoaded = true;
    });
    // If this screen was opened to highlight a marker, and that marker
    // was previously removed, re-enable it now that we've loaded the saved
    // removed IDs.
    if (widget.highlightMarkerKey != null &&
        _removedMarkerIds.containsKey(widget.highlightMarkerKey)) {
      final updated = Map<String, DateTime>.from(_removedMarkerIds);
      updated.remove(widget.highlightMarkerKey);
      if (!mounted) return;
      setState(() {
        _removedMarkerIds = updated;
      });
      await _markerService.saveRemovedIds(updated);
    }
  }

  /// True when the user hid or removed this pin *after* it was shared.
  ///
  /// The comparison is what keeps a caption removed once from swallowing the
  /// next pin that reuses it; see [_hiddenMarkerIds].
  bool _isLocallyDropped(_SharedMarker marker) {
    final hiddenAt = _hiddenMarkerIds[marker.id];
    if (hiddenAt != null && hiddenAt.isAfter(marker.timestamp)) return true;
    final removedAt = _removedMarkerIds[marker.id];
    return removedAt != null && removedAt.isAfter(marker.timestamp);
  }

  bool _checkLocationPlausibility(double lat, double lon) {
    const double epsilon = 1e-6;
    return (lat.abs() > epsilon || lon.abs() > epsilon) &&
        lat >= -90.0 &&
        lat <= 90.0 &&
        lon >= -180.0 &&
        lon <= 180.0;
  }

  double _standardDeviation(List<double> values) {
    if (values.length <= 1) {
      return 0.0;
    }

    final mean = values.reduce((a, b) => a + b) / values.length;

    double sumSquaredDiff = 0.0;
    for (final value in values) {
      final diff = value - mean;
      sumSquaredDiff += diff * diff;
    }

    // Sample standard deviation (n-1) — most appropriate here
    final variance = sumSquaredDiff / (values.length - 1);

    return sqrt(variance);
  }

  // Calculate zoom level based on the spread of points (std deviation in degrees)
  double _zoomFromStdDev(double latStdDev, double lonStdDev) {
    final maxSpread = max(latStdDev, lonStdDev);
    if (maxSpread <= 0) return 13.0;
    // Approximate: each zoom level halves the visible area
    // ~0.01 degrees spread -> zoom 13, ~0.1 -> zoom 10, ~1.0 -> zoom 7
    final zoom = 10.0 - log(maxSpread * 10 + 1) / ln10 * 3;
    return zoom.clamp(4.0, 15.0);
  }

  bool _isDesktopPlatform(TargetPlatform platform) {
    return platform == TargetPlatform.linux ||
        platform == TargetPlatform.windows ||
        platform == TargetPlatform.macOS;
  }

  void _zoomMapBy(double delta) {
    final camera = _mapController.camera;
    final nextZoom = (camera.zoom + delta)
        .clamp(_mapMinZoom, _mapMaxZoom)
        .toDouble();
    _mapController.move(camera.center, nextZoom);
  }

  Widget _buildMapControls(
    BuildContext context, {
    required LatLng center,
    required double zoom,
    required LatLng? selfPosition,
  }) {
    final hasSelf = selfPosition != null;
    final toggleIcon = _mapControlsCollapsed
        ? Icons.add_location_alt_outlined
        : Icons.close;
    final expandedButtonCount = hasSelf ? 5 : 4;
    final expandedHeight = expandedButtonCount * 48.0;
    return SizedBox(
      height: expandedHeight,
      child: Align(
        alignment: Alignment.bottomRight,
        child: Card(
          margin: EdgeInsets.zero,
          elevation: 4,
          child: AnimatedSize(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(toggleIcon),
                  tooltip: _mapControlsCollapsed
                      ? context.l10n.pathMap_expandPanel
                      : context.l10n.pathMap_collapsePanel,
                  onPressed: () {
                    setState(() {
                      _mapControlsCollapsed = !_mapControlsCollapsed;
                    });
                  },
                ),
                if (!_mapControlsCollapsed) ...[
                  IconButton(
                    icon: const Icon(Icons.add),
                    tooltip: context.l10n.map_zoomIn,
                    onPressed: () => _zoomMapBy(1),
                  ),
                  IconButton(
                    icon: const Icon(Icons.remove),
                    tooltip: context.l10n.map_zoomOut,
                    onPressed: () => _zoomMapBy(-1),
                  ),
                  IconButton(
                    icon: const Icon(Icons.crop_free),
                    tooltip: context.l10n.map_centerMap,
                    onPressed: () => _mapController.move(center, zoom),
                  ),
                  if (hasSelf)
                    IconButton(
                      icon: const Icon(Icons.my_location),
                      tooltip: context.l10n.map_centerOnMe,
                      onPressed: () => _mapController.move(
                        selfPosition,
                        max(_zoom, 14),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Selector3<MeshCoreConnector, AppSettingsService, PathHistoryService,
        (_MapConnectorSnapshot, AppSettings, int)>(
      selector: (_, connector, settings, paths) => (
        _MapConnectorSnapshot.fromConnector(connector, connector.allContacts),
        settings.settings,
        paths.routesVersion,
      ),
      builder: (context, selection, child) {
        final connector = selection.$1.connector;
        final settingsService = context.read<AppSettingsService>();
        final pathHistory = context.read<PathHistoryService>();
        if (!_traceDraftRestored) {
          _restorePathTraceDraft();
        }
        _resetTraceForChangedRadio(connector);
        if (!checkConnectionAndNavigate(connector)) {
          return const SizedBox.shrink();
        }

        // Under another page the map is not seen: the last tree is handed
        // back as it is, and the return (didPopNext) builds anew once. A
        // dialog or a sheet over the map is no page to the route observer.
        final lastBuilt = _lastBuiltBody;
        if (!_isCurrentRouteActive && lastBuilt != null) return lastBuilt;

        final tileCache = context.read<MapTileCacheService>();
        final isDesktop = _isDesktopPlatform(defaultTargetPlatform);
        final settings = settingsService.settings;
        final servSettings = context.watch<SettingsSectionsService>();
        // Built once per build: the merge of the node's contacts with the
        // discovered ones costs a millisecond at a thousand nodes.
        final allContacts = connector.allContacts;
        final connectorSnapshot = selection.$1;
        // Only the set of routes matters here: a record refreshed by another
        // advert copy moves `version` but not `routesVersion`.
        final pathHistoryVersion = pathHistory.routesVersion;
        // Local only while the network map is unavailable: the switch under
        // the search row is not shown then either.
        final mapSource = networkMapAvailable
            ? context.select<UiViewStateService, MapSourceOption>(
                (service) => service.mapSource,
              )
            : MapSourceOption.local;
        final showLocal = mapSource != MapSourceOption.online;
        final showOnline = _showsOnline(mapSource);
        // The candidates feed the repeater search, which reads them only
        // while it is on.
        final locateRepeaterCandidates =
            servSettings.locateUnknownRepeatersEnabled
            ? _locateRepeaterCandidates(allContacts)
            : const <McoContactLocationCandidate>[];
        _maybeRefreshLocatedRepeaters(
          connector: connector,
          settings: settings,
          service: servSettings,
          candidates: locateRepeaterCandidates,
        );
        _channelMarkerStyles.syncTo(connector.selfPublicKeyHex);
        _channelMarkerStyles.trackChannels(connector.channels);
        connector.ensureSharedChannelHistoryLoaded();
        connector.ensureContactHistoryLoaded();

        final contacts = settings.mapShowDiscoveryContacts
            ? allContacts
            : allContacts.where((c) => c.isActive).toList();

        final highlightPosition = widget.highlightPosition;
        final sharedMarkers = settings.mapShowMarkers
            ? _collectSharedMarkers(
                    connector,
                    connectorSnapshot.markerSignature,
                  )
                  .where(
                    (marker) =>
                        !_isLocallyDropped(marker) &&
                        _channelMarkerStyles.isVisible(marker.channelName),
                  )
                  .toList()
            : <_SharedMarker>[];

        // Filter by time
        final now = DateTime.now();
        _mcoF4 = showLocal ? _mcoF0?.b('', settings.mapTimeFilterHours, _freshness.index, now) ?? const [] : const [];
        final filteredByTime = settings.mapTimeFilterHours == 0
            ? contacts
            : contacts.where((c) {
                final hoursSinceLastSeen = now.difference(c.lastHeard).inHours;
                return hoursSinceLastSeen <= settings.mapTimeFilterHours;
              }).toList();

        // Quick activity filter (search bar chips)
        final filteredByFreshness = switch (_freshness) {
          _Freshness.all => filteredByTime,
          _Freshness.online =>
            filteredByTime.where((c) => _ageOf(c) == _NodeAge.online).toList(),
          _Freshness.recent =>
            filteredByTime.where((c) => _ageOf(c) != _NodeAge.stale).toList(),
          _Freshness.stale =>
            filteredByTime.where((c) => _ageOf(c) == _NodeAge.stale).toList(),
        };

        // Filter by key prefix
        final keyPrefix = settings.mapKeyPrefix.trim();
        final filteredByKeyPrefix =
            (settings.mapKeyPrefixEnabled && keyPrefix.isNotEmpty)
            ? filteredByFreshness.where((c) {
                return c.publicKeyHex.toLowerCase().startsWith(
                  keyPrefix.toLowerCase(),
                );
              }).toList()
            : filteredByFreshness;

        // Filter by location
        var contactsWithLocation = filteredByKeyPrefix.where((c) {
          return c.hasLocation;
        }).toList();
        final neighborFocus = widget.neighborFocus;
        if (neighborFocus != null) {
          contactsWithLocation = neighborFocus.mergeVisibleContacts(
            currentlyVisible: contactsWithLocation,
            mapContacts: contacts,
            allContacts: allContacts,
          );
        }

        // All contacts with a known location — used as anchors regardless of
        // time/key-prefix filters so that repeaters are always available.
        final allContactsWithLocation = allContacts
            .where((c) => c.hasLocation)
            .toList();

        // Guessed markers represent the same node types as known-location
        // markers, so apply the node-type filters before estimating positions.
        final guessCandidates = _filterContactsBySettings(
          filteredByKeyPrefix,
          settings,
          noLocations: true,
        );

        // Compute guessed locations with caching
        final maxRangeKm = _estimateLoRaRangeKm(connector);
        // The same inputs as ever, hashed instead of joined into a string of
        // a hundred kilobytes per build: each candidate's key and path, each
        // anchor's key, position and last hop, the routes and the radio.
        final cacheKey = Object.hash(
          Object.hashAll([
            for (final c in guessCandidates)
              Object.hash(c.publicKeyHex, _bytesSignature(c.path)),
          ]),
          Object.hashAll([
            for (final c in allContactsWithLocation)
              Object.hash(
                c.publicKeyHex,
                c.latitude,
                c.longitude,
                _bytesSignature(
                  c.path.isNotEmpty
                      ? c.path.sublist(max(0, c.path.length - c.pathHashWidth))
                      : const <int>[],
                ),
              ),
          ]),
          pathHistoryVersion,
          connector.currentFreqHz,
          connector.currentSf,
          connector.currentBwHz,
          connector.currentTxPower,
          settings.mapShowGuessedLocations,
        );
        if (cacheKey != _guessedLocationsCacheKey) {
          _guessedLocationsCacheKey = cacheKey;
          _cachedGuessedLocations = settings.mapShowGuessedLocations
              ? _computeGuessedLocations(
                  guessCandidates,
                  allContactsWithLocation,
                  pathHistory,
                  maxRangeKm,
                )
              : [];
        }
        final guessedLocations = settings.mapShowGuessedLocations
            ? _cachedGuessedLocations
            : <_GuessedLocation>[];
        final locatedRepeaterGuesses = _locatedRepeaterGuesses(
          guessCandidates,
          servSettings,
        );
        final locatedRepeaterGuessKeys = locatedRepeaterGuesses
            .map((guess) => guess.contact.publicKeyHex.toLowerCase())
            .toSet();
        final allGuessedLocations = <_GuessedLocation>[
          ...guessedLocations.where(
            (guess) => !locatedRepeaterGuessKeys.contains(
              guess.contact.publicKeyHex.toLowerCase(),
            ),
          ),
          ...locatedRepeaterGuesses,
        ];
        final estimatedMarkersVisible = !settings.mapShowOverlaps;
        final prefixRepeaters =
            _prefixRepeaterEstimates.isNotEmpty &&
                servSettings.locateUnknownRepeatersEnabled &&
                (settings.mapShowRepeaters || _isBuildingPathTrace)
            ? EstimatedRepeaterMap.visiblePrefixRepeaters(
                _prefixRepeaterEstimates,
                knownNodes: connector.allContactsUnfiltered,
                keyPrefixFilter: settings.mapKeyPrefixEnabled
                    ? settings.mapKeyPrefix
                    : '',
              )
            : const <McoEstimatedContactLocation>[];
        final estimateLinkPolylines = estimatedMarkersVisible
            ? _buildEstimateLinkPolylines(
                namedKeys: locatedRepeaterGuessKeys,
                prefixRepeaters: prefixRepeaters,
              )
            : const <Polyline>[];

        _polylines
          ..clear()
          ..addAll(_buildPathTracePolylines());

        // Collect polylines for shared markers' history with dashed lines
        final List<Polyline> sharedMarkerPolylines = [];
        for (final marker in sharedMarkers) {
          if (marker.history.isNotEmpty) {
            final points = List<LatLng>.from(marker.history);
            points.add(marker.position);
            sharedMarkerPolylines.add(
              Polyline(
                points: points,
                color: marker.isChannel
                    ? (marker.isPublicChannel
                          ? MapPalette.cluster
                          : MapPalette.router)
                    : MapPalette.shared,
                strokeWidth: 3,
              ),
            );
          }
        }
        final wardrive = _wardriveService!;
        // Derived from the samples once per change of the list or of the
        // selection; the service builds a new list at every change, so the
        // list itself is the version.
        final selectedCoverageSamples = _selectedCoverageMemo.of(
          (
            wardrive.recentSamples,
            _selectedWardriveCoverageHash,
            _selectedWardriveCoveragePrecision,
            wardrive.coveragePrecision,
          ),
          () => _selectedWardriveCoverageSamples(wardrive),
        );
        final hasSelectedCoverage = selectedCoverageSamples.isNotEmpty;
        final wardriveAnsweredKeys = hasSelectedCoverage
            ? _wardriveResponderKeysFromSamples(selectedCoverageSamples)
            : wardrive.currentDiscoveryPublicKeys
                  .map((key) => key.toLowerCase())
                  .toSet();
        final wardriveHighlightActive =
            hasSelectedCoverage || wardrive.lastDiscoveryRequestAt != null;
        final wardriveDisableClustering =
            hasSelectedCoverage || wardrive.hasMapState;
        final selfDisplayPosition = _selfDisplayPosition(connector, wardrive);
        final wardriveDiscoveryPolylines = hasSelectedCoverage
            ? _buildWardriveCoveragePolylines(
                selectedCoverageSamples,
                contactsWithLocation,
              )
            : _buildWardriveDiscoveryPolylines(
                selfDisplayPosition,
                contactsWithLocation,
                wardriveAnsweredKeys,
                wardrive,
              );
        final estimatedResponderPolylines = estimatedMarkersVisible
            ? _buildEstimatedResponderPolylines(
                origins: _estimatedResponderOrigins(
                  selectedCoverageSamples,
                  selfDisplayPosition,
                  wardriveAnsweredKeys,
                ),
                guessedLocations: allGuessedLocations,
                prefixRepeaters: prefixRepeaters,
                wardrive: hasSelectedCoverage ? null : wardrive,
              )
            : const <Polyline>[];
        final wardriveCoveragePolygons = wardrive.hasMapState
            ? _coveragePolygonsMemo.of(
                (wardrive.recentSamples, wardrive.coveragePrecision),
                () => WardriveCoverageHelper.buildPolygons(
                  wardrive.recentSamples,
                  coveragePrecision: wardrive.coveragePrecision,
                ),
              )
            : const <Polygon>[];
        final repeaterCoverageSamples = _repeaterCoverageMemo.of(
          (
            wardrive.recentSamples,
            Object.hashAllUnordered(_wardriveCoverageRepeaterKeys),
          ),
          () => _wardriveRepeaterCoverageSamples(wardrive),
        );
        final repeaterCoveragePolygons = repeaterCoverageSamples.isEmpty
            ? const <Polygon>[]
            : _repeaterPolygonsMemo.of(
                (repeaterCoverageSamples, wardrive.coveragePrecision),
                () => WardriveCoverageHelper.buildFixedColorPolygons(
                  repeaterCoverageSamples,
                  color: MapPalette.selected,
                  coveragePrecision: wardrive.coveragePrecision,
                ),
              );
        final repeaterCoveragePolylines = repeaterCoverageSamples.isEmpty
            ? const <Polyline>[]
            : _buildWardriveRepeaterCoveragePolylines(
                repeaterCoverageSamples,
                contactsWithLocation,
              );
        final neighborFocusPolylines = neighborFocus?.buildPolylines(
          contactsWithLocation,
          color: Colors.purpleAccent.withValues(alpha: 0.85),
        ) ?? const <Polyline>[];
        final highlightLinkPolylines = highlightPosition == null
            ? const <Polyline>[]
            : [
                for (final anchor in widget.highlightLinks)
                  Polyline(
                    points: [highlightPosition, anchor],
                    strokeWidth: 2.5,
                    color: Colors.purpleAccent.withValues(alpha: 0.85),
                  ),
              ];
        final neighborFocusPoints =
            neighborFocus?.points(contactsWithLocation) ?? const <LatLng>[];

        // Calculate center and zoom of all nodes, or default to (0, 0)
        LatLng center = const LatLng(0, 0);
        double initialZoom = 10.0;
        final wardriveSamplePoints = wardrive.hasMapState
            ? _samplePointsMemo.of(
                wardrive.recentSamples,
                () => [
                  for (final sample in wardrive.recentSamples)
                    LatLng(sample.latitude, sample.longitude),
                ],
              )
            : const <LatLng>[];
        final hasMapContent =
            _mcoF4.isNotEmpty ||
            contactsWithLocation.isNotEmpty ||
            sharedMarkers.isNotEmpty ||
            locatedRepeaterGuesses.isNotEmpty ||
            wardriveSamplePoints.isNotEmpty ||
            selfDisplayPosition != null ||
            _points.isNotEmpty ||
            _isSelectingPoi ||
            highlightPosition != null;
        if (_mcoF4.isNotEmpty || contactsWithLocation.isNotEmpty ||
            sharedMarkers.isNotEmpty ||
            wardriveSamplePoints.isNotEmpty ||
            selfDisplayPosition != null) {
          final allPoints = <LatLng>[
            for (final item in _mcoF4) LatLng(item.c, item.d),
            ...contactsWithLocation.map(
              (c) => LatLng(c.latitude!, c.longitude!),
            ),
            ...sharedMarkers.map((m) => m.position),
            ...locatedRepeaterGuesses.map((guess) => guess.position),
            ...wardriveSamplePoints,
            ?selfDisplayPosition,
          ];
          if (allPoints.length >= 3) {
            final latValues = allPoints.map((p) => p.latitude).toList();
            final lonValues = allPoints.map((p) => p.longitude).toList();

            final meanLat =
                latValues.reduce((a, b) => a + b) / latValues.length;
            final meanLon =
                lonValues.reduce((a, b) => a + b) / lonValues.length;
            final latStdDev = _standardDeviation(latValues);
            final lonStdDev = _standardDeviation(lonValues);

            final filteredPoints = allPoints
                .where(
                  (p) =>
                      (p.latitude - meanLat).abs() <= latStdDev * 2 &&
                      (p.longitude - meanLon).abs() <= lonStdDev * 2,
                )
                .toList();

            if (filteredPoints.isNotEmpty) {
              final filteredLatValues = filteredPoints
                  .map((p) => p.latitude)
                  .toList();
              final filteredLonValues = filteredPoints
                  .map((p) => p.longitude)
                  .toList();
              final avgLat = filteredLatValues.reduce((a, b) => a + b);
              final avgLon = filteredLonValues.reduce((a, b) => a + b);
              center = LatLng(
                avgLat / filteredPoints.length,
                avgLon / filteredPoints.length,
              );
              // Use std deviation of filtered points for zoom
              final filteredLatStdDev = _standardDeviation(filteredLatValues);
              final filteredLonStdDev = _standardDeviation(filteredLonValues);
              initialZoom = _zoomFromStdDev(
                filteredLatStdDev,
                filteredLonStdDev,
              );
            } else {
              center = LatLng(meanLat, meanLon);
              initialZoom = _zoomFromStdDev(latStdDev, lonStdDev);
            }
          } else {
            double avgLat = 0.0;
            double avgLon = 0.0;
            for (final point in allPoints) {
              avgLat += point.latitude;
              avgLon += point.longitude;
            }
            center = LatLng(
              avgLat / allPoints.length,
              avgLon / allPoints.length,
            );
            initialZoom = 12.0;
          }
        }
        if (_usesMainMapCenterMemory && _sessionCenter != null) {
          center = _sessionCenter!;
        }
        if (neighborFocusPoints.isNotEmpty) {
          center = neighborFocus!.center(contactsWithLocation)!;
          if (neighborFocusPoints.length == 1) {
            initialZoom = 15.0;
          } else {
            initialZoom = _zoomFromStdDev(
              _standardDeviation(
                neighborFocusPoints.map((point) => point.latitude).toList(),
              ),
              _standardDeviation(
                neighborFocusPoints.map((point) => point.longitude).toList(),
              ),
            );
          }
        }
        if (highlightPosition != null) {
          if (widget.highlightLinks.isEmpty) {
            center = highlightPosition;
            initialZoom = widget.highlightZoom;
          } else {
            final highlightedPoints = [
              highlightPosition,
              ...widget.highlightLinks,
            ];
            center = LatLng(
              highlightedPoints.fold<double>(
                    0,
                    (sum, point) => sum + point.latitude,
                  ) /
                  highlightedPoints.length,
              highlightedPoints.fold<double>(
                    0,
                    (sum, point) => sum + point.longitude,
                  ) /
                  highlightedPoints.length,
            );
            initialZoom = _zoomFromStdDev(
              _standardDeviation(
                highlightedPoints.map((point) => point.latitude).toList(),
              ),
              _standardDeviation(
                highlightedPoints.map((point) => point.longitude).toList(),
              ),
            );
          }
        }
        initialZoom = MapSessionZoom.resolve(
          initialZoom,
          minZoom: _mapMinZoom,
          maxZoom: _mapMaxZoom,
        );

        // Re center map after removed markers have loaded
        if (!_hasInitializedMap &&
            _removedMarkersLoaded &&
            _mapLocationResolutionReady &&
            (hasMapContent || !showLocal || _mcoF0?.i != true || _mcoF6)) {
          _hasInitializedMap = true;
          _showNodeLabels = initialZoom >= _labelZoomThreshold;
          _zoom = initialZoom;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              if (hasMapContent && !_mcoF6) {
                _mapController.move(center, initialZoom);
              }
              _fitInitialTraceViewport();
            }
          });
        }

        // The map is one of the tab-like entries, which stay arrow-less and
        // unpoppable while connected. Opened on top of something else — a
        // coordinate link in a chat, a shared marker, the location picker —
        // it gets the arrow automatically and returns where it came from.
        final showBackButton =
            !widget.hideBackButton && Navigator.canPop(context);
        final allowBack = showBackButton || !connector.isConnected;

        final visibleContacts = _filterContactsBySettings(
          contactsWithLocation,
          settings,
        );
        Contact? selectedContact;
        if (_selectedKey != null) {
          for (final c in allContacts) {
            if (c.publicKeyHex == _selectedKey) {
              selectedContact = c;
              break;
            }
          }
        }
        final locatedTotal = allContacts.where((c) => c.hasLocation).length;
        final hiddenCount = max<int>(0, locatedTotal - visibleContacts.length) + max<int>(0, (_mcoF0?.h ?? 0) - _mcoF4.length);
        final onlineCount = visibleContacts
            .where((c) => _ageOf(c) == _NodeAge.online)
            .length;
        final repeaterCount = visibleContacts
            .where((c) => c.type == advTypeRepeater)
            .length;

        final built = PopScope(
          canPop: allowBack && !_isBuildingPathTrace,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && _isBuildingPathTrace) {
              _closePathTrace();
            }
          },
          child: Scaffold(
            appBar: AppBar(
              title: AppBarTitle(context.l10n.map_title),
              centerTitle: true,
              automaticallyImplyLeading: showBackButton,
              bottom: const SyncProgressAppBarBottom(),
              actions: [
                if (!connector.isOfflineMode && !_isBuildingPathTrace)
                  IconButton(
                    icon: const Icon(Icons.radar),
                    onPressed: selfDisplayPosition == null
                        ? null
                        : () => _startPath(selfDisplayPosition),
                    tooltip: context.l10n.contacts_pathTrace,
                  ),
                if (!_isBuildingPathTrace)
                  IconButton(
                    icon: const LosIcon(),
                    onPressed: () {
                      final candidates = <LineOfSightEndpoint>[];
                      if (selfDisplayPosition != null) {
                        candidates.add(
                          LineOfSightEndpoint(
                            label: context.l10n.pathTrace_you,
                            point: selfDisplayPosition,
                            color: Colors.teal,
                            icon: Icons.person_pin_circle,
                          ),
                        );
                      }
                      for (final c in contactsWithLocation) {
                        candidates.add(
                          LineOfSightEndpoint(
                            label: c.name,
                            point: LatLng(c.latitude!, c.longitude!),
                            color: _getNodeColor(c.type),
                            icon: _getNodeIcon(c.type),
                          ),
                        );
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LineOfSightMapScreen(
                            title: context.l10n.map_losScreenTitle,
                            candidates: candidates,
                          ),
                        ),
                      );
                    },
                    tooltip: context.l10n.map_lineOfSight,
                  ),
                PopupMenuButton(
                  itemBuilder: (context) => <PopupMenuEntry<dynamic>>[
                    ...QuickSwitchBar.mcoE2(this.context, (index) => _handleQuickSwitch(index, this.context)),
                    if (!connector.isOfflineMode &&
                        !_isBuildingPathTrace &&
                        selfDisplayPosition != null)
                      PopupMenuItem(
                        child: PopupMenuRow(
                          icon: Icons.radar,
                          text: context.l10n.contacts_pathTrace,
                        ),
                        onTap: () => _startPath(selfDisplayPosition),
                      ),
                    if (!_isBuildingPathTrace)
                      PopupMenuItem(
                        child: PopupMenuRow(
                          leading: const LosIcon(),
                          text: context.l10n.map_lineOfSight,
                        ),
                        onTap: () {
                          final candidates = <LineOfSightEndpoint>[];
                          if (selfDisplayPosition != null) {
                            candidates.add(
                              LineOfSightEndpoint(
                                label: context.l10n.pathTrace_you,
                                point: selfDisplayPosition,
                                color: MapPalette.selected,
                                icon: Icons.person_pin_circle,
                              ),
                            );
                          }
                          for (final c in contactsWithLocation) {
                            candidates.add(
                              LineOfSightEndpoint(
                                label: c.name,
                                point: LatLng(c.latitude!, c.longitude!),
                                color: _getNodeColor(c.type),
                                icon: _getNodeIcon(c.type),
                              ),
                            );
                          }
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LineOfSightMapScreen(
                                title: context.l10n.map_losScreenTitle,
                                candidates: candidates,
                              ),
                            ),
                          );
                        },
                      ),
                    if (!connector.isOfflineMode)
                      PopupMenuItem(
                        child: PopupMenuRow(
                          icon: Icons.delete_sweep_outlined,
                          text: context.l10n.map_clearDiscoveredContactsCache,
                        ),
                        onTap: () =>
                            _clearDiscoveredContactsCache(context, connector),
                      ),
                    PopupMenuItem(
                      child: PopupMenuRow(
                        icon: Icons.pin_drop_outlined,
                        text: context.l10n.map_showMarksFromChannels,
                      ),
                      onTap: () => _openChannelMarkerSettings(connector),
                    ),
                    const PopupMenuDivider(),
                    PopupMenuItem(
                      child: PopupMenuRow(
                        icon: Icons.logout,
                        iconColor: Theme.of(context).colorScheme.error,
                        text: connectionMenuShowsDisconnect(connector) ? context.l10n.common_disconnect : context.l10n.common_connect,
                      ),
                      onTap: () => connectionMenuShowsDisconnect(connector)
                          ? _disconnect(this.context, connector)
                          : showConnectSheet(this.context),
                    ),
                    PopupMenuItem(
                      child: PopupMenuRow(
                        icon: Icons.settings,
                        text: context.l10n.settings_title,
                      ),
                      onTap: () {
                        if (_blockMapActionIfOffline(connector)) return;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SettingsScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                  icon: const Icon(Icons.more_vert),
                ),
              ],
            ),
            body: Stack(
              key: _mapBodyKey,
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: center,
                    initialZoom: initialZoom,
                    minZoom: _mapMinZoom,
                    maxZoom: _mapMaxZoom,
                    interactionOptions: InteractionOptions(
                      flags: ~InteractiveFlag.rotate,
                      scrollWheelVelocity: isDesktop ? 0.012 : 0.005,
                      cursorKeyboardRotationOptions:
                          CursorKeyboardRotationOptions.disabled(),
                      keyboardOptions: isDesktop
                          ? const KeyboardOptions(
                              enableArrowKeysPanning: true,
                              enableWASDPanning: true,
                              enableRFZooming: true,
                            )
                          : const KeyboardOptions.disabled(),
                    ),
                    onTap: (_, latLng) {
                      if (widget.locationPickerMode) {
                        Navigator.pop(context, latLng);
                        return;
                      }
                      if (_isSelectingPoi) {
                        setState(() {
                          _isSelectingPoi = false;
                        });
                        _shareMarker(
                          context: context,
                          connector: connector,
                          position: latLng,
                          defaultLabel: context.l10n.map_pointOfInterest,
                          flags: 'poi',
                        );
                        return;
                      }

                      _clearEstimateLinks();
                      _selectWardriveCoverageAt(wardrive, latLng);
                    },
                    onSecondaryTap: (tapPosition, latLng) {
                      if (widget.locationPickerMode) return;
                      unawaited(
                        _showWardriveCoverageBlockMenu(
                          wardrive: wardrive,
                          point: latLng,
                          globalPosition: tapPosition.global,
                        ),
                      );
                    },
                    onLongPress: (tapPosition, latLng) {
                      if (widget.locationPickerMode) {
                        Navigator.pop(context, latLng);
                        return;
                      }
                      if (_isSelectingPoi) {
                        setState(() {
                          _isSelectingPoi = false;
                        });
                        _shareMarker(
                          context: context,
                          connector: connector,
                          position: latLng,
                          defaultLabel: context.l10n.map_pointOfInterest,
                          flags: 'poi',
                        );
                        return;
                      }

                      unawaited(
                        _handleMapLongPress(
                          connector: connector,
                          wardrive: wardrive,
                          point: latLng,
                          globalPosition: tapPosition.global,
                        ),
                      );
                    },
                    onMapReady: () {
                      if (showOnline) _requestOnlineData();
                    },
                    onMapEvent: (event) {
                      if (showOnline &&
                          (event is MapEventMoveEnd ||
                              event is MapEventFlingAnimationEnd ||
                              event is MapEventScrollWheelZoom ||
                              event is MapEventDoubleTapZoomEnd)) {
                        _requestOnlineData();
                      }
                    },
                    onPositionChanged: (camera, hasGesture) {
                      if (hasGesture) { _mcoF6 = true; }
                      MapSessionZoom.remember(camera.zoom);
                      if (_usesMainMapCenterMemory) {
                        _sessionCenter = camera.center;
                      }
                      // Track zoom in half-step buckets so cluster/marker
                      // detail levels update without rebuilding every frame.
                      final bucket = (camera.zoom * 2).roundToDouble() / 2;
                      final shouldShow = camera.zoom >= _labelZoomThreshold;
                      if ((bucket != _zoom || shouldShow != _showNodeLabels) &&
                          mounted) {
                        setState(() {
                          _zoom = bucket;
                          _showNodeLabels = shouldShow;
                        });
                      }
                    },
                  ),
                  children: [
                    tileCache.buildTileLayer(context),
                    if (_polylines.isNotEmpty && _isBuildingPathTrace)
                      PolylineLayer(polylines: _polylines),
                    if (sharedMarkerPolylines.isNotEmpty)
                      PolylineLayer(polylines: sharedMarkerPolylines),
                    if (wardriveCoveragePolygons.isNotEmpty)
                      PolygonLayer(polygons: wardriveCoveragePolygons),
                    if (repeaterCoveragePolygons.isNotEmpty)
                      PolygonLayer(polygons: repeaterCoveragePolygons),
                    if (wardriveDiscoveryPolylines.isNotEmpty)
                      PolylineLayer(polylines: wardriveDiscoveryPolylines),
                    if (estimatedResponderPolylines.isNotEmpty)
                      PolylineLayer(polylines: estimatedResponderPolylines),
                    if (estimateLinkPolylines.isNotEmpty)
                      PolylineLayer(polylines: estimateLinkPolylines),
                    if (repeaterCoveragePolylines.isNotEmpty)
                      PolylineLayer(polylines: repeaterCoveragePolylines),
                    if (neighborFocusPolylines.isNotEmpty)
                      PolylineLayer(polylines: neighborFocusPolylines),
                    if (highlightLinkPolylines.isNotEmpty)
                      PolylineLayer(polylines: highlightLinkPolylines),
                    if (showOnline)
                      ...buildNetworkMapOnlineLayers(
                        controller: _online,
                        repeaters: filterNetworkMapRepeaters(
                          _online.repeaters,
                          settings: settings,
                          now: now,
                          statuses: switch (_freshness) {
                            _Freshness.all => null,
                            _Freshness.online => const {
                              NetworkMapRepeaterStatus.active,
                            },
                            _Freshness.recent => const {
                              NetworkMapRepeaterStatus.active,
                              NetworkMapRepeaterStatus.recent,
                            },
                            _Freshness.stale => const {
                              NetworkMapRepeaterStatus.stale,
                            },
                          },
                        ),
                        showLinks: settings.mapShowOnlineLinks,
                        localMarkerKeys: showLocal
                            ? {for (final c in visibleContacts) c.publicKeyHex}
                            : const {},
                        onTap: (repeater) =>
                            _showOnlineRepeater(context, connector, repeater),
                      ),
                    if (_mcoF0 case final source?) mcoF4(source, _mcoF4),
                    CoincidentRepeaterMarkerLayer(
                      maxZoom: _mapMaxZoom,
                      repeaterKeys: {
                        for (final item in _mcoF4) item.a,
                        if (showLocal)
                          for (final contact in visibleContacts)
                            if (contact.type == advTypeRepeater)
                              contact.publicKeyHex,
                      },
                      markers: [
                        if (_mcoF0 case final source?) ...mcoF1(context, source, _mcoF4,
                          showLabels: _showNodeLabels,
                          interactive: !_isBuildingPathTrace && !widget.routePickerMode && !widget.locationPickerMode,
                          buildLabel: (key, point, label) => _buildNodeLabelMarker(key: key, point: point, label: label)),
                        if (highlightPosition != null &&
                            widget.showHighlightPin)
                          Marker(
                            point: highlightPosition,
                            width: 44,
                            height: 44,
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: widget.highlightAsEstimate
                                      ? Colors.purpleAccent
                                      : MapPalette.batteryLow,
                                  border: Border.all(
                                    color: MapPalette.markerOutline,
                                    width: 3,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: MapPalette.markerShadow,
                                      blurRadius: 8,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  widget.highlightAsEstimate
                                      ? Icons.not_listed_location
                                      : Icons.location_on,
                                  color: Colors.white,
                                  size: 25,
                                ),
                              ),
                            ),
                          ),
                        if (highlightPosition != null &&
                            widget.highlightAsEstimate &&
                            (widget.highlightLabel?.isNotEmpty ?? false))
                          _buildNodeLabelMarker(
                            point: highlightPosition,
                            label: widget.highlightLabel!,
                          ),
                        if (showLocal && estimatedMarkersVisible)
                          ..._buildGuessedMarker(
                            allGuessedLocations,
                            showLabels: _showNodeLabels,
                            wardriveHighlightActive: wardriveHighlightActive,
                            wardriveAnsweredKeys: wardriveAnsweredKeys,
                          ),
                        if (showLocal && estimatedMarkersVisible)
                          ..._buildPrefixRepeaterMarkers(
                            prefixRepeaters,
                            servSettings,
                            showLabels: _showNodeLabels,
                            wardriveHighlightActive: wardriveHighlightActive,
                            wardriveAnsweredKeys: wardriveAnsweredKeys,
                          ),
                        if (showLocal)
                          ..._buildNodeMarkersCached(
                            visibleContacts,
                            settings,
                            connectorSnapshot.batterySignature,
                            _freshness,
                            settings.mapTimeFilterHours,
                            settings.mapKeyPrefixEnabled,
                            settings.mapKeyPrefix,
                            settings.mapShowDiscoveryContacts,
                            Object.hashAllUnordered(
                              settings.batteryChemistryByRepeaterId.entries.map(
                                (entry) => Object.hash(entry.key, entry.value),
                              ),
                            ),
                            showLabels: _showNodeLabels,
                            wardriveHighlightActive: wardriveHighlightActive,
                            wardriveDisableClustering:
                                wardriveDisableClustering,
                            wardriveAnsweredKeys: wardriveAnsweredKeys,
                          ),
                        ..._buildPoiAndSelfMarkers(
                          sharedMarkers,
                          selfPosition: selfDisplayPosition,
                          clusterPois:
                              settings.mapClusterNodes &&
                              !settings.mapShowOverlaps &&
                              !_isBuildingPathTrace,
                        ),
                        if (_showNodeLabels && selfDisplayPosition != null)
                          _buildNodeLabelMarker(
                            point: selfDisplayPosition,
                            label: context.l10n.pathTrace_you,
                          ),
                      ],
                    ),
                  ],
                ),
                if (!connector.isOfflineMode &&
                    !_isBuildingPathTrace &&
                    wardrive.hasMapState)
                  WardriveStatusPanel(
                    wardrive: wardrive,
                    panelKey: _wardrivePanelKey,
                    collapsed: _wardrivePanelCollapsed,
                    autoUploadEnabled:
                        _wardriveUploadService.isAutoUploadEnabledSync,
                    screenWakelockEnabled: wardrive.screenWakelockEnabled,
                    inBackgroundEnabled: wardrive.runInBackgroundEnabled,
                    continuousGpsEnabled: wardrive.continuousGpsEnabled,
                    followMeEnabled: wardrive.followMeEnabled,
                    repeaterNames: _wardriveUploadRepeaterNames(),
                    onToggleCollapsed: () {
                      setState(() {
                        _wardrivePanelCollapsed = !_wardrivePanelCollapsed;
                      });
                    },
                    onDataAction: (action) {
                      unawaited(_handleWardriveDataAction(action, wardrive));
                    },
                    onResultSelected: (result) =>
                        _focusWardriveResponder(connector, result),
                    onIntervalSubmitted: (value) =>
                        _updateWardriveAutoDiscoveryInterval(wardrive, value),
                    formatLastSeen: _formatLastSeen,
                  ),
                if (!_isBuildingPathTrace)
                  _buildTopOverlay(
                    context,
                    mapSource: mapSource,
                    connector: connector,
                    settingsService: settingsService,
                    allContacts: allContacts,
                    guessedLocations: allGuessedLocations,
                    visibleCount:
                        _mcoF4.length + visibleContacts.length +
                        ((settings.mapShowGuessedLocations ||
                                locatedRepeaterGuesses.isNotEmpty)
                            ? allGuessedLocations.length
                            : 0),
                    onlineCount: onlineCount + _mcoF4.where((item) => now.difference(item.e).inMinutes <= 60).length,
                    repeaterCount: repeaterCount,
                    hiddenCount: hiddenCount,
                    pinCount: sharedMarkers.length,
                  ),
                if (showOnline &&
                    !_isBuildingPathTrace &&
                    selectedContact == null &&
                    (_online.state == NetworkMapLoadState.zoomIn ||
                        _online.state == NetworkMapLoadState.error))
                  _buildOnlineHint(context, _online.state),
                MapActionButtonsLayer(
                  child: AnimatedBuilder(
                    animation: wardrive,
                    builder: (context, _) => _buildMapActionButtons(
                      context: context,
                      connector: connector,
                      settingsService: settingsService,
                      wardrive: wardrive,
                      center: center,
                      zoom: initialZoom,
                    ),
                  ),
                ),
                if (_isBuildingPathTrace) _buildPathTraceOverlay(),
                if (selectedContact != null && !_isBuildingPathTrace)
                  _buildSelectedNodeCard(context, selectedContact, connector),
              ],
            ),
            bottomNavigationBar: SafeArea(
              top: false,
              child: Selector<MeshCoreConnector, (int, int)>(
                selector: (_, radio) => (
                  radio.getTotalContactsUnreadCount(),
                  radio.getTotalChannelsUnreadCount(),
                ),
                builder: (context, unread, child) => QuickSwitchBar(
                  selectedIndex: 2,
                  onDestinationSelected: (index) =>
                      _handleQuickSwitch(index, context),
                  contactsUnreadCount: unread.$1,
                  channelsUnreadCount: unread.$2,
                  highContrast: true,
                ),
              ),
            ),
          ),
        );
        // Protect the whole route while the trace panel is open: a back swipe
        // can start in its outer margin, outside the panel's own hit-test box.
        final protected = EdgeSwipePopBlocker(
          enabled: _isBuildingPathTrace,
          child: built,
        );
        _lastBuiltBody = protected;
        return protected;
      },
    );
  }

  // Keep the dormant badge source reachable to the analyzer without a
  // build flag or a user-facing option. The indicator remains hidden.
  static bool get _showMapFilterCountBadge => false;

  Widget _buildMapActionButtons({
    required BuildContext context,
    required MeshCoreConnector connector,
    required AppSettingsService settingsService,
    required WardriveService wardrive,
    required LatLng center,
    required double zoom,
  }) {
    // Indicator retained for a later decision; filtering itself stays active.
    final showFilterCountBadge = _showMapFilterCountBadge;
    final activeFilters = showFilterCountBadge
        ? _activeFilterCount(settingsService.settings)
        : 0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!settingsService.settings.hideMapZoomControls) ...[
          _buildMapControls(
            context,
            center: center,
            zoom: zoom,
            selfPosition: _selfDisplayPosition(connector, wardrive),
          ),
          const SizedBox(height: 12),
        ],
        if (!connector.isOfflineMode) ...[
          FloatingActionButton.small(
            heroTag: 'wardrive_toggle',
            onPressed: () => _openWardrivePanel(wardrive),
            tooltip: context.l10n.map_wardrive,
            child: const Icon(Icons.directions_car_filled),
          ),
          const SizedBox(height: 12),
          FloatingActionButton.small(
            heroTag: 'wardrive_discovery',
            onPressed: connector.isConnected
                ? () => _sendWardriveDiscovery(wardrive)
                : null,
            tooltip: context.l10n.map_wardriveZeroHopDiscovery,
            child:
                wardrive.isSendingDiscovery ||
                    wardrive.isAwaitingDiscoveryResponse
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: Builder(
                      builder: (context) => CircularProgressIndicator(
                        strokeWidth: 2,
                        color: IconTheme.of(context).color,
                      ),
                    ),
                  )
                : const Icon(Icons.radar),
          ),
          const SizedBox(height: 12),
        ],
        FloatingActionButton(
          heroTag: null,
          onPressed: () => _showFilterDialog(context, settingsService),
          tooltip: context.l10n.map_filterNodes,
          child: showFilterCountBadge
              ? Badge.count(
                  count: activeFilters,
                  isLabelVisible: activeFilters > 0,
                  child: const Icon(Icons.filter_list),
                )
              : const Icon(Icons.filter_list),
        ),
      ],
    );
  }

  void _openWardrivePanel(WardriveService wardrive) {
    setState(() {
      _wardrivePanelCollapsed = false;
    });
    wardrive.showMapState();
  }

  Future<void> _sendWardriveDiscovery(WardriveService wardrive) async {
    if (wardrive.isSendingDiscovery) return;

    final waitSeconds = _wardriveDiscoveryWaitSeconds();
    if (waitSeconds != null) {
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveDiscoveryWait(waitSeconds)),
      );
      return;
    }

    try {
      await wardrive.sendZeroHopDiscoveryRequest(
        startWardrive: wardrive.isRunning,
      );
      if (!mounted) return;
      _centerMapOnWardriveDiscoveryLocation(wardrive);
      setState(() {
        _wardriveDiscoveryRetryAt = DateTime.now().add(
          _wardriveDiscoveryRetryDelay,
        );
        _clearSelectedWardriveCoverage();
      });
    } catch (error) {
      debugPrint('[Wardrive] Discovery request failed: $error');
    }
  }

  void _centerMapOnWardriveDiscoveryLocation(WardriveService wardrive) {
    var latitude = wardrive.lastPhoneLatitude;
    var longitude = wardrive.lastPhoneLongitude;
    if (latitude == null || longitude == null) {
      final connector = context.read<MeshCoreConnector>();
      final nodeUsesGps = connector.currentCustomVars?['gps'] == '1';
      if (nodeUsesGps) {
        latitude = connector.selfLatitude;
        longitude = connector.selfLongitude;
      }
    }
    if (latitude == null || longitude == null) return;
    _mapController.move(
      LatLng(latitude, longitude),
      _mapController.camera.zoom,
    );
  }

  int? _wardriveDiscoveryWaitSeconds() {
    final retryAt = _wardriveDiscoveryRetryAt;
    if (retryAt == null) return null;
    final remaining = retryAt.difference(DateTime.now());
    if (remaining.inMicroseconds <= 0) {
      _wardriveDiscoveryRetryAt = null;
      return null;
    }
    return (remaining.inMilliseconds / Duration.millisecondsPerSecond)
        .ceil()
        .clamp(1, _wardriveDiscoveryRetryDelay.inSeconds)
        .toInt();
  }

  void _updateWardriveAutoDiscoveryInterval(
    WardriveService wardrive,
    String value,
  ) {
    final seconds = int.tryParse(value);
    if (seconds == null) return;
    wardrive.setAutoDiscoveryIntervalSeconds(seconds);
  }

  Future<void> _handleWardriveDataAction(
    WardriveDataAction action,
    WardriveService wardrive,
  ) async {
    switch (action) {
      case WardriveDataAction.start:
        try {
          await wardrive.sendZeroHopDiscoveryRequest();
        } catch (error) {
          debugPrint('[Wardrive] Start failed: $error');
        }
        break;
      case WardriveDataAction.stop:
        wardrive.stop();
        break;
      case WardriveDataAction.upload:
        await _uploadWardriveSamples(wardrive);
        break;
      case WardriveDataAction.uploadSites:
        await _manageWardriveUploadSites();
        break;
      case WardriveDataAction.autoUpload:
        await _toggleWardriveAutoUpload(wardrive);
        break;
      case WardriveDataAction.screenWakelock:
        await _toggleWardriveScreenWakelock(wardrive);
        break;
      case WardriveDataAction.inBackground:
        await _toggleWardriveInBackground(wardrive);
        break;
      case WardriveDataAction.continuousGps:
        await _toggleWardriveContinuousGps(wardrive);
        break;
      case WardriveDataAction.followMe:
        await _toggleWardriveFollowMe(wardrive);
        break;
      case WardriveDataAction.coverageResolution:
        await _setWardriveCoverageResolution(wardrive);
        break;
      case WardriveDataAction.exportSamples:
        await _exportWardriveSamples(wardrive);
        break;
      case WardriveDataAction.importSamples:
        await _showImportWardriveSamplesDialog(wardrive);
        break;
      case WardriveDataAction.clear:
        await _confirmClearWardriveSamples(wardrive);
        break;
    }
  }

  Future<void> _toggleWardriveAutoUpload(WardriveService wardrive) async {
    final enabled = !_wardriveUploadService.isAutoUploadEnabledSync;
    await _wardriveUploadService.setAutoUploadEnabled(enabled);
    if (enabled) {
      unawaited(wardrive.runAutoUpload());
    }
    if (!mounted) return;
    setState(() {});
    _showMapSnackBar(
      content: Text(
        enabled
            ? context.l10n.map_wardriveAutoUploadEnabled
            : context.l10n.map_wardriveAutoUploadDisabled,
      ),
    );
  }

  Future<void> _toggleWardriveScreenWakelock(WardriveService wardrive) async {
    await wardrive.setScreenWakelockEnabled(!wardrive.screenWakelockEnabled);
    _syncWardriveScreenWakelock();
  }

  Future<void> _toggleWardriveInBackground(WardriveService wardrive) async {
    final enable = !wardrive.runInBackgroundEnabled;
    final WardriveBackgroundRequirement? missing;
    try {
      missing = await wardrive.setRunInBackgroundEnabled(enable);
    } catch (error) {
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(error.toString()),
        backgroundColor: Colors.red,
      );
      return;
    }
    if (!mounted || missing == null) return;
    // The option stays off: what the phone still has to allow, for the user
    // to grant on the screen just shown or on the next tap.
    _showMapSnackBar(
      content: Text(
        context.l10n.map_wardriveBackgroundNeeds(
          wardriveBackgroundRequirementText(context.l10n, missing),
        ),
      ),
      backgroundColor: MeshPalette.warn,
    );
  }

  Future<void> _toggleWardriveContinuousGps(WardriveService wardrive) async {
    await wardrive.setContinuousGpsEnabled(!wardrive.continuousGpsEnabled);
  }

  Future<void> _toggleWardriveFollowMe(WardriveService wardrive) async {
    await wardrive.setFollowMeEnabled(!wardrive.followMeEnabled);
    _syncWardriveFollowMe(force: wardrive.followMeEnabled);
  }

  Future<void> _setWardriveCoverageResolution(WardriveService wardrive) async {
    final selected = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.map_wardriveCoverageResolution),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(context.l10n.map_wardriveCoverageResolutionPrompt),
            const SizedBox(height: 16),
            for (final option in _wardriveCoverageResolutionOptions())
              ListTile(
                title: Text(option.title),
                subtitle: Text(option.subtitle),
                trailing: option.precision == wardrive.coveragePrecision
                    ? const Icon(Icons.check)
                    : null,
                onTap: () => Navigator.of(dialogContext).pop(option.precision),
              ),
          ],
        ),
      ),
    );

    if (selected == null) return;
    await wardrive.setCoveragePrecision(selected);
    if (!mounted) return;
    setState(_clearSelectedWardriveCoverage);
  }

  List<_WardriveCoverageResolutionOption> _wardriveCoverageResolutionOptions() {
    return [
      _WardriveCoverageResolutionOption(
        precision: 4,
        title: context.l10n.map_wardriveCoverageRegional,
        subtitle: context.l10n.map_wardriveCoverageRegionalSubtitle,
      ),
      _WardriveCoverageResolutionOption(
        precision: 5,
        title: context.l10n.map_wardriveCoverageCity,
        subtitle: context.l10n.map_wardriveCoverageCitySubtitle,
      ),
      _WardriveCoverageResolutionOption(
        precision: 6,
        title: context.l10n.map_wardriveCoverageNeighborhood,
        subtitle: context.l10n.map_wardriveCoverageNeighborhoodSubtitle,
      ),
      _WardriveCoverageResolutionOption(
        precision: 7,
        title: context.l10n.map_wardriveCoverageStreet,
        subtitle: context.l10n.map_wardriveCoverageStreetSubtitle,
      ),
      _WardriveCoverageResolutionOption(
        precision: 8,
        title: context.l10n.map_wardriveCoverageBuilding,
        subtitle: context.l10n.map_wardriveCoverageBuildingSubtitle,
      ),
    ];
  }

  Future<void> _uploadWardriveSamples(
    WardriveService wardrive, {
    bool includeUploaded = false,
  }) async {
    if (wardrive.savedSamplesCount == 0) {
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveNoSamplesToUpload),
      );
      return;
    }

    var currentSite = '';
    var currentBatch = 0;
    var totalBatches = 0;
    WardriveUploadProgress? uploadProgress;
    WardriveUploadProgress effectiveUploadProgress() {
      return uploadProgress ??
          WardriveUploadProgress(
            siteName: currentSite,
            currentBatch: currentBatch,
            totalBatches: totalBatches,
            phase: WardriveUploadStatusPhase.waitingForConnection,
            sentSamples: 0,
            totalSamples: wardrive.savedSamplesCount,
          );
    }

    var uploadDialogOpen = true;
    StateSetter? setUploadState;
    final cancelToken = WardriveUploadCancelToken();
    final rootNavigator = Navigator.of(context, rootNavigator: true);

    void closeUploadDialog() {
      if (!uploadDialogOpen) return;
      uploadDialogOpen = false;
      rootNavigator.pop();
    }

    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, setState) {
            setUploadState = setState;
            final progress = effectiveUploadProgress();
            return AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(
                    currentSite.isEmpty
                        ? context.l10n.map_wardriveUploadingSamples
                        : context.l10n.map_wardriveUploadingTo(currentSite),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  if (progress.totalBatches > 1)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        context.l10n.map_wardriveUploadBatch(
                          progress.currentBatch,
                          progress.totalBatches,
                        ),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Column(
                      children: [
                        Text(
                          context.l10n.map_wardriveUploadSamplesProgress(
                            progress.sentSamples,
                            progress.totalSamples,
                          ),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _formatWardriveUploadProgress(context, progress),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    cancelToken.cancel();
                    closeUploadDialog();
                  },
                  child: Text(context.l10n.common_cancel),
                ),
              ],
            );
          },
        ),
      ).whenComplete(() {
        uploadDialogOpen = false;
        setUploadState = null;
      }),
    );

    try {
      final results = await _wardriveUploadService.uploadToSelectedSites(
        repeaterNames: _wardriveUploadRepeaterNames(),
        cancelToken: cancelToken,
        includeUploaded: includeUploaded,
        onProgress: (siteName, current, total) {
          setUploadState?.call(() {
            currentSite = siteName;
            currentBatch = current;
            totalBatches = total;
          });
        },
        onUploadProgress: (progress) {
          setUploadState?.call(() {
            currentSite = progress.siteName;
            currentBatch = progress.currentBatch;
            totalBatches = progress.totalBatches;
            uploadProgress = progress;
          });
        },
      );

      if (!mounted) return;
      closeUploadDialog();
      final reuploadRequested = await _showWardriveUploadResults(results);
      if (reuploadRequested && mounted) {
        await _uploadWardriveSamples(wardrive, includeUploaded: true);
      }
    } on WardriveUploadCancelledException {
      if (!mounted) return;
      closeUploadDialog();
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveUploadCancelled),
      );
    } catch (error) {
      if (!mounted) return;
      closeUploadDialog();
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveUploadFailed(error.toString())),
        backgroundColor: Colors.red,
      );
    }
  }

  String _formatWardriveUploadProgress(
    BuildContext context,
    WardriveUploadProgress progress,
  ) {
    switch (progress.phase) {
      case WardriveUploadStatusPhase.waitingForConnection:
        return context.l10n.map_wardriveUploadWaitingConnection;
      case WardriveUploadStatusPhase.uploading:
        return context.l10n.map_wardriveUploadConnectionEstablished;
      case WardriveUploadStatusPhase.processingServer:
        return context.l10n.map_wardriveUploadProcessingServer;
      case WardriveUploadStatusPhase.serverResponse:
        return context.l10n.map_wardriveUploadServerResponse(
          progress.statusCode ?? 200,
        );
      case WardriveUploadStatusPhase.timeoutTreatedAsSuccess:
        return context.l10n.map_wardriveUploadTimeoutTreatedAsSuccess;
      case WardriveUploadStatusPhase.serverError:
        return context.l10n.map_wardriveUploadServerError(
          progress.statusCode ?? 0,
        );
      case WardriveUploadStatusPhase.requestError:
        return context.l10n.map_wardriveUploadRequestError(
          progress.error ?? '',
        );
    }
  }

  Future<bool> _showWardriveUploadResults(
    Map<String, WardriveUploadResult> results,
  ) async {
    final allSuccess = results.values.every((result) => result.success);
    final canReupload = _canReuploadWardriveResults(results);
    final reuploadRequested = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          allSuccess
              ? context.l10n.map_wardriveUploadComplete
              : context.l10n.map_wardriveUploadResults,
        ),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: results.entries
                .map(
                  (entry) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      entry.value.success
                          ? Icons.check_circle
                          : Icons.error_outline,
                      color: entry.value.success ? Colors.green : Colors.red,
                    ),
                    title: Text(entry.key),
                    subtitle: Text(_formatWardriveUploadResult(entry.value)),
                  ),
                )
                .toList(),
          ),
        ),
        actions: [
          if (canReupload)
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(context.l10n.map_wardriveReUpload),
            ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.common_ok),
          ),
        ],
      ),
    );
    return reuploadRequested ?? false;
  }

  bool _canReuploadWardriveResults(Map<String, WardriveUploadResult> results) {
    return results.isNotEmpty &&
        results.values.every(
          (result) =>
              result.success &&
              result.uploadedCount == null &&
              result.noNewSamples,
        );
  }

  String _formatWardriveUploadResult(WardriveUploadResult result) {
    if (!result.success) return result.message;
    if (result.noNewSamples) return context.l10n.map_wardriveSamplesNoNew;
    final count = result.uploadedCount;
    if (count == null) return result.message;
    return context.l10n.map_wardriveSamplesUploaded(count);
  }

  Future<void> _manageWardriveUploadSites() async {
    final sites = List<WardriveUploadSite>.from(
      await _wardriveUploadService.loadSites(),
    );
    final selectedNames = (await _wardriveUploadService.loadSelectedSiteNames())
        .toSet();

    if (!mounted) return;
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(context.l10n.map_wardriveManageUploadSites),
          content: SizedBox(
            width: 460,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.65,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.map_wardriveSelectUploadSites,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Flexible(
                    child: sites.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Text(
                              context.l10n.map_wardriveNoUploadSitesConfigured,
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: sites.length,
                            itemBuilder: (context, index) {
                              final site = sites[index];
                              final selected = selectedNames.contains(
                                site.name,
                              );
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Theme.of(
                                        context,
                                      ).dividerColor.withValues(alpha: 0.45),
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      12,
                                      10,
                                      6,
                                      6,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                site.name,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                site.url,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onSurfaceVariant,
                                                    ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                [
                                                  '${context.l10n.map_wardriveUploadBatchSize}: ${site.uploadBatchSize}',
                                                  if (site
                                                      .treatTimeoutAsSuccess)
                                                    context
                                                        .l10n
                                                        .map_wardriveTreatTimeoutAsSuccess,
                                                ].join(' • '),
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.bodySmall,
                                              ),
                                              const SizedBox(height: 4),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  IconButton(
                                                    tooltip: context
                                                        .l10n
                                                        .common_edit,
                                                    icon: const Icon(
                                                      Icons.edit,
                                                      size: 20,
                                                    ),
                                                    onPressed: () async {
                                                      final edited =
                                                          await _showWardriveUploadSiteDialog(
                                                            site: site,
                                                            existingSites:
                                                                sites,
                                                          );
                                                      if (edited == null) {
                                                        return;
                                                      }
                                                      setDialogState(() {
                                                        sites[index] = edited;
                                                        if (selectedNames
                                                            .remove(
                                                              site.name,
                                                            )) {
                                                          selectedNames.add(
                                                            edited.name,
                                                          );
                                                        }
                                                      });
                                                    },
                                                  ),
                                                  IconButton(
                                                    tooltip: context
                                                        .l10n
                                                        .common_delete,
                                                    icon: const Icon(
                                                      Icons.delete_outline,
                                                      size: 20,
                                                    ),
                                                    onPressed: () async {
                                                      final confirmed =
                                                          await _confirmDeleteWardriveUploadSite(
                                                            site,
                                                          );
                                                      if (confirmed != true) {
                                                        return;
                                                      }
                                                      setDialogState(() {
                                                        sites.removeAt(index);
                                                        selectedNames.remove(
                                                          site.name,
                                                        );
                                                      });
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Checkbox(
                                          value: selected,
                                          onChanged: (value) {
                                            setDialogState(() {
                                              if (value == true) {
                                                selectedNames.add(site.name);
                                              } else {
                                                selectedNames.remove(site.name);
                                              }
                                            });
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton.icon(
              onPressed: () async {
                final site = await _showWardriveUploadSiteDialog(
                  existingSites: sites,
                );
                if (site == null) return;
                setDialogState(() {
                  sites.add(site);
                  selectedNames.add(site.name);
                });
              },
              icon: const Icon(Icons.add),
              label: Text(context.l10n.map_wardriveAddSite),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(context.l10n.common_cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(context.l10n.common_save),
            ),
          ],
        ),
      ),
    );

    if (saved != true) return;
    await _wardriveUploadService.saveSites(sites);
    await _wardriveUploadService.saveSelectedSiteNames(selectedNames.toList());
    if (!mounted) return;
    _showMapSnackBar(
      content: Text(context.l10n.map_wardriveUploadSitesUpdated),
    );
  }

  Future<WardriveUploadSite?> _showWardriveUploadSiteDialog({
    WardriveUploadSite? site,
    required List<WardriveUploadSite> existingSites,
  }) async {
    var nameValue = site?.name ?? '';
    var urlValue = site?.url ?? '';
    var batchSizeValue =
        (site?.uploadBatchSize ?? WardriveUploadService.defaultUploadBatchSize)
            .toString();
    var treatTimeoutAsSuccess = site?.treatTimeoutAsSuccess ?? false;
    final result = await showDialog<WardriveUploadSite>(
      context: context,
      builder: (dialogContext) {
        String? nameError;
        String? urlError;
        String? batchSizeError;
        return StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: Text(
              site == null
                  ? context.l10n.map_wardriveAddUploadSite
                  : context.l10n.map_wardriveEditUploadSite,
            ),
            content: SizedBox(
              width: 420,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      initialValue: nameValue,
                      onChanged: (value) => nameValue = value,
                      decoration: InputDecoration(
                        labelText: context.l10n.map_wardriveNameLabel,
                        errorText: nameError,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      initialValue: urlValue,
                      onChanged: (value) => urlValue = value,
                      decoration: InputDecoration(
                        labelText: context.l10n.map_wardriveUrlLabel,
                        errorText: urlError,
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.url,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      initialValue: batchSizeValue,
                      onChanged: (value) => batchSizeValue = value,
                      decoration: InputDecoration(
                        labelText: context.l10n.map_wardriveUploadBatchSize,
                        errorText: batchSizeError,
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                    const SizedBox(height: 4),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      value: treatTimeoutAsSuccess,
                      onChanged: (value) {
                        setDialogState(() {
                          treatTimeoutAsSuccess = value ?? false;
                        });
                      },
                      title: Text(
                        context.l10n.map_wardriveTreatTimeoutAsSuccess,
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(context.l10n.common_cancel),
              ),
              FilledButton(
                onPressed: () {
                  final name = nameValue.trim();
                  final url = urlValue.trim();
                  final batchSize = int.tryParse(batchSizeValue);
                  final parsedUri = Uri.tryParse(url);
                  final duplicateName = existingSites.any(
                    (existing) =>
                        existing.name != site?.name &&
                        existing.name.toLowerCase() == name.toLowerCase(),
                  );
                  setDialogState(() {
                    nameError = name.isEmpty
                        ? context.l10n.map_wardriveNameRequired
                        : duplicateName
                        ? context.l10n.map_wardriveNameExists
                        : null;
                    urlError =
                        parsedUri == null ||
                            !parsedUri.hasScheme ||
                            !parsedUri.hasAuthority
                        ? context.l10n.map_wardriveValidUrlRequired
                        : null;
                    batchSizeError =
                        batchSize == null ||
                            batchSize <
                                WardriveUploadService.minUploadBatchSize ||
                            batchSize > WardriveUploadService.maxUploadBatchSize
                        ? context.l10n.map_wardriveUploadBatchSizeInvalid(
                            WardriveUploadService.minUploadBatchSize,
                            WardriveUploadService.maxUploadBatchSize,
                          )
                        : null;
                  });
                  if (nameError != null ||
                      urlError != null ||
                      batchSizeError != null) {
                    return;
                  }
                  Navigator.of(dialogContext).pop(
                    WardriveUploadSite(
                      name: name,
                      url: url,
                      treatTimeoutAsSuccess: treatTimeoutAsSuccess,
                      uploadBatchSize: batchSize!,
                    ),
                  );
                },
                child: Text(context.l10n.common_save),
              ),
            ],
          ),
        );
      },
    );
    return result;
  }

  Future<bool?> _confirmDeleteWardriveUploadSite(
    WardriveUploadSite site,
  ) async {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.map_wardriveDeleteSite),
        content: Text(context.l10n.map_wardriveDeleteSiteConfirm(site.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(context.l10n.common_delete),
          ),
        ],
      ),
    );
  }

  Map<String, String> _wardriveUploadRepeaterNames() {
    final names = <String, String>{};
    final contacts = context.read<MeshCoreConnector>().allContactsUnfiltered;
    for (final contact in contacts) {
      final key = contact.publicKeyHex.toUpperCase();
      if (key.isNotEmpty && contact.name.isNotEmpty) {
        names[key] = contact.name;
      }
    }
    return names;
  }

  Future<void> _exportWardriveSamples(WardriveService wardrive) async {
    if (wardrive.savedSamplesCount == 0) {
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveNoSamplesToExport),
      );
      return;
    }

    final json = await wardrive.exportSamplesJson();
    if (!mounted) return;
    try {
      final fileName = 'meshcore_wardrive_${_wardriveExportTimestamp()}.json';
      final shareText = context.l10n.map_wardriveExportShareText;
      await Clipboard.setData(ClipboardData(text: json));
      await SharePlus.instance.share(
        ShareParams(
          subject: shareText,
          text: shareText,
          files: [
            XFile.fromData(
              Uint8List.fromList(utf8.encode(json)),
              mimeType: 'application/json',
              name: fileName,
            ),
          ],
        ),
      );
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveSamplesExported),
      );
    } catch (error) {
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveExportFailed(error.toString())),
        backgroundColor: Colors.red,
      );
    }
  }

  String _wardriveExportTimestamp() {
    return DateTime.now()
        .toUtc()
        .toIso8601String()
        .replaceAll(':', '-')
        .replaceAll('.', '-')
        .replaceAll('T', '_')
        .replaceAll('Z', '');
  }

  Future<void> _showImportWardriveSamplesDialog(
    WardriveService wardrive,
  ) async {
    final clipboardData = await Clipboard.getData('text/plain');
    final clipboardText = clipboardData?.text;
    var importText = '';
    if (clipboardText != null &&
        (clipboardText.contains('meshcore_wardrive_data') ||
            clipboardText.contains('meshcore-open-wardrive-samples'))) {
      importText = clipboardText;
    }

    if (!mounted) return;

    final rawJson = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(context.l10n.map_wardriveImportSamples),
          content: SizedBox(
            width: 420,
            child: TextFormField(
              initialValue: importText,
              minLines: 6,
              maxLines: 10,
              onChanged: (value) => importText = value,
              decoration: InputDecoration(
                hintText: context.l10n.map_wardriveImportHint,
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(context.l10n.common_cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(importText),
              child: Text(context.l10n.map_wardriveImport),
            ),
          ],
        );
      },
    );

    if (!mounted || rawJson == null) return;
    try {
      final imported = await wardrive.importSamplesJson(rawJson);
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(
          imported == 0
              ? context.l10n.map_wardriveNoNewSamplesImported
              : context.l10n.map_wardriveSamplesImported(imported),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveImportFailed(error.toString())),
        backgroundColor: Colors.red,
      );
    }
  }

  Future<void> _confirmClearWardriveSamples(WardriveService wardrive) async {
    if (wardrive.savedSamplesCount == 0) {
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveNoSamplesToClear),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.map_wardriveClearSamplesTitle),
        content: Text(
          context.l10n.map_wardriveClearSamplesConfirm(
            wardrive.savedSamplesCount,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(context.l10n.common_clear),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    await wardrive.clearSamples();
    if (!mounted) return;
    setState(_clearSelectedWardriveCoverage);
    _showMapSnackBar(
      content: Text(context.l10n.map_wardriveSamplesCleared),
    );
  }

  List<_GuessedLocation> _computeGuessedLocations(
    List<Contact> allContacts,
    List<Contact> withLocation,
    PathHistoryService pathHistory,
    double? maxRangeKm,
  ) {
    final result = <_GuessedLocation>[];
    final unloadedHistories = <String>[];
    // Paths keep the width they were learned with, so index every width.
    final anchorsByPrefix = <String, List<Contact>>{};
    for (final repeater in withLocation) {
      if (repeater.type != advTypeRepeater) continue;
      for (var width = 1; width <= 3; width++) {
        if (repeater.publicKey.length < width) continue;
        final prefix = PathHelper.formatHopHex(
          repeater.publicKey.sublist(0, width),
        );
        anchorsByPrefix.putIfAbsent(prefix, () => []).add(repeater);
      }
    }

    for (final contact in allContacts) {
      if (contact.hasLocation) continue;
      if (contact.lastSeen.isBefore(
        DateTime.now().subtract(const Duration(hours: 24)),
      )) {
        continue; // skip stale contacts
      }

      final anchorSet = <LatLng>{};

      // Collect the contact-side (last-hop) repeater from every known path.
      // path = [device-side hop, ..., contact-side hop]
      // Only the last hop chunk is actually within radio range of the contact.
      // A read without side effects: this runs inside build, and a read that
      // started loads and reported them rebuilt the map on every frame once
      // the candidates outnumbered the cache. Histories not cached yet are
      // requested after the frame, in one batch that reports at most once.
      final cachedPaths = pathHistory.peekRecentPaths(contact.publicKeyHex);
      if (cachedPaths == null) unloadedHistories.add(contact.publicKeyHex);
      final pathSets = <(List<int>, int)>[
        (contact.path.toList(), contact.pathHashWidth),
        ...(cachedPaths ?? const <PathRecord>[]).map(
          (r) => (
            r.pathBytes,
            Contact.inferPathHashWidth(r.hopCount, r.pathBytes.length),
          ),
        ),
      ];
      for (final (pathBytes, hopWidth) in pathSets) {
        if (pathBytes.isEmpty) continue;
        final lastHop = pathBytes.sublist(max(0, pathBytes.length - hopWidth));
        if (lastHop.isEmpty) continue;

        final repeaters = anchorsByPrefix[PathHelper.formatHopHex(lastHop)];
        if (repeaters != null && repeaters.isNotEmpty) {
          final repeater = repeaters.first;
          anchorSet.add(LatLng(repeater.latitude!, repeater.longitude!));
        }
      }

      // Filter anchors that are geometrically inconsistent with radio range.
      // Two anchors more than 2 * maxRange apart cannot both be in direct radio
      // range of the same node, so isolated outliers are removed.
      final anchors = maxRangeKm != null && anchorSet.length > 1
          ? _filterConsistentAnchors(anchorSet.toList(), maxRangeKm)
          : anchorSet.toList();

      if (anchors.isEmpty) continue;

      final LatLng position;
      if (anchors.length == 1) {
        // Spread single-anchor guesses around the anchor so they remain visible.
        position = _offsetGuessedPosition(
          anchors[0],
          contact,
          radiusMeters: 330,
        );
        if (!_checkLocationPlausibility(
          position.latitude,
          position.longitude,
        )) {
          continue; // discard implausible guesses near (0, 0)
        }
      } else {
        double lat = 0, lon = 0, weight = 1.0, totalWeight = 0;
        for (final a in anchors) {
          lat += a.latitude * weight;
          lon += a.longitude * weight;
          totalWeight += weight;
          // weight subsequent anchors less to create a bias towards the first (if more than 2)
          weight = weight / 2;
        }
        position = _offsetGuessedPosition(
          LatLng(lat / totalWeight, lon / totalWeight),
          contact,
          radiusMeters: anchors.length >= 3 ? 80 : 120,
        );
        if (!_checkLocationPlausibility(
          position.latitude,
          position.longitude,
        )) {
          continue; // discard implausible guesses near (0, 0
        }
      }
      result.add(
        _GuessedLocation(
          contact: contact,
          position: position,
          highConfidence: anchors.length >= 2,
        ),
      );
    }

    if (unloadedHistories.isNotEmpty) {
      _requestPathHistories(pathHistory, unloadedHistories);
    }
    return result;
  }

  /// Asks for the histories the guessed positions could not read yet, once
  /// the frame is out: `ensureLoaded` reports at most once for the batch, and
  /// silently for histories seen before, so the pass converges.
  void _requestPathHistories(
    PathHistoryService pathHistory,
    List<String> contactKeyHexes,
  ) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(pathHistory.ensureLoaded(contactKeyHexes));
    });
  }

  List<McoContactLocationCandidate> _locateRepeaterCandidates(
    List<Contact> contacts,
  ) => [
    for (final contact in contacts)
      if (contact.type == advTypeRepeater)
        McoContactLocationCandidate(
          publicKey: List<int>.unmodifiable(contact.publicKey),
          name: contact.name,
          contactType: contact.type,
          pathBytes: List<int>.unmodifiable(contact.path),
          pathHashByteWidth:
              contact.pathLength > 0 &&
                  contact.path.length >= contact.pathLength &&
                  contact.path.length % contact.pathLength == 0
              ? (contact.path.length ~/ contact.pathLength)
                    .clamp(1, 4)
                    .toInt()
              : null,
          lastSeen: contact.lastSeen,
          latitude: contact.latitude,
          longitude: contact.longitude,
        ),
  ];

  List<_GuessedLocation> _locatedRepeaterGuesses(
    List<Contact> contacts,
    SettingsSectionsService service,
  ) {
    if (!service.locateUnknownRepeatersEnabled) {
      return const <_GuessedLocation>[];
    }
    final contactsByKey = {
      for (final contact in contacts) contact.publicKeyHex.toLowerCase(): contact,
    };
    final result = <_GuessedLocation>[];
    for (final estimate in _locatedRepeaterEstimates) {
      final contact = contactsByKey[estimate.publicKeyHex.toLowerCase()];
      if (contact == null || contact.hasLocation) continue;
      if (contact.type != advTypeRepeater) continue;
      result.add(
        _GuessedLocation(
          contact: contact,
          position: LatLng(estimate.latitude, estimate.longitude),
          highConfidence: estimate.highConfidence,
        ),
      );
    }
    return result;
  }

  List<Marker> _buildPrefixRepeaterMarkers(
    List<McoEstimatedContactLocation> repeaters,
    SettingsSectionsService service, {
    required bool showLabels,
    required bool wardriveHighlightActive,
    required Set<String> wardriveAnsweredKeys,
  }) {
    final markers = <Marker>[];
    final foregroundMarkers = <Marker>[];
    for (final repeater in repeaters) {
      final answered = EstimatedRepeaterMap.prefixAnswered(
        repeater,
        wardriveAnsweredKeys,
      );
      final dimmed =
          _neighborFocusActive || (wardriveHighlightActive && !answered);
      final target = answered ? foregroundMarkers : markers;
      target.add(
        EstimatedRepeaterMap.prefixMarker(
          repeater,
          opacity: dimmed ? 0.3 : 1.0,
          onTap: () {
            _selectEstimateLinks(repeater.publicKeyHex);
            final description = service.unknownRepeaterDescription(
              context,
              repeater.name,
            );
            if (description != null) {
              _showMapSnackBar(content: Text(description));
            }
          },
        ),
      );
      if (showLabels) {
        target.add(
          _buildNodeLabelMarker(
            point: LatLng(repeater.latitude, repeater.longitude),
            label: repeater.name,
          ),
        );
      }
    }
    return [...markers, ...foregroundMarkers];
  }

  /// Where a responder's line starts: for a selected coverage cell the newest
  /// sample of each responder, as [_buildWardriveCoveragePolylines] picks it,
  /// and this node otherwise.
  Map<String, LatLng> _estimatedResponderOrigins(
    List<WardriveSample> selectedCoverageSamples,
    LatLng? selfPoint,
    Set<String> answeredKeys,
  ) {
    if (selectedCoverageSamples.isNotEmpty) {
      final latest = <String, WardriveSample>{};
      for (final sample in selectedCoverageSamples) {
        if (sample.pingSuccess != true) continue;
        final key = _wardriveResponderKeyFromSample(sample).toLowerCase();
        if (key.isEmpty) continue;
        final existing = latest[key];
        if (existing == null ||
            sample.timestamp.isAfter(existing.timestamp)) {
          latest[key] = sample;
        }
      }
      return {
        for (final entry in latest.entries)
          entry.key: LatLng(entry.value.latitude, entry.value.longitude),
      };
    }
    if (selfPoint == null) return const {};
    return {for (final key in answeredKeys) key: selfPoint};
  }

  /// Lines to the responders that stand on the map by estimate, named or
  /// prefix-only; the ones with a position of their own keep their builders.
  List<Polyline> _buildEstimatedResponderPolylines({
    required Map<String, LatLng> origins,
    required List<_GuessedLocation> guessedLocations,
    required List<McoEstimatedContactLocation> prefixRepeaters,
    required WardriveService? wardrive,
  }) {
    if (origins.isEmpty) return const <Polyline>[];
    return [
      for (final link in EstimatedRepeaterMap.responderLinks(
        origins: origins,
        named: [
          for (final guess in guessedLocations)
            (
              publicKeyHex: guess.contact.publicKeyHex,
              position: guess.position,
            ),
        ],
        prefixOnly: prefixRepeaters,
      ))
        ..._buildWardriveResponderLine(
          link.from,
          link.to,
          isIgnored: wardrive?.isRepeaterIgnored(link.responderKey) ?? false,
        ),
    ];
  }

  /// A tap on an estimated repeater also shows what its estimate rests on. A
  /// guess of the map's own has no stored estimate, so it just moves the
  /// selection away from whatever was shown.
  void _showEstimatedNodeInfo(
    BuildContext context,
    Contact contact, {
    required LatLng guessedPosition,
  }) {
    _selectEstimateLinks(contact.publicKeyHex);
    _showNodeInfo(context, contact, guessedPosition: guessedPosition);
  }

  void _selectEstimateLinks(String publicKeyHex) {
    final key = publicKeyHex.toLowerCase();
    if (_estimateLinksKey == key) return;
    setState(() => _estimateLinksKey = key);
  }

  void _clearEstimateLinks() {
    if (_estimateLinksKey == null) return;
    setState(() => _estimateLinksKey = null);
  }

  /// Rays of the selected estimate, as long as its marker is on the map.
  List<Polyline> _buildEstimateLinkPolylines({
    required Set<String> namedKeys,
    required List<McoEstimatedContactLocation> prefixRepeaters,
  }) {
    final key = _estimateLinksKey;
    if (key == null) return const <Polyline>[];
    for (final estimate in _locatedRepeaterEstimates) {
      final estimateKey = estimate.publicKeyHex.toLowerCase();
      if (estimateKey == key && namedKeys.contains(estimateKey)) {
        return EstimatedRepeaterMap.linkPolylines(estimate);
      }
    }
    for (final estimate in prefixRepeaters) {
      if (estimate.publicKeyHex.toLowerCase() == key) {
        return EstimatedRepeaterMap.linkPolylines(estimate);
      }
    }
    return const <Polyline>[];
  }

  void _maybeRefreshLocatedRepeaters({
    required MeshCoreConnector connector,
    required AppSettings settings,
    required SettingsSectionsService service,
    required List<McoContactLocationCandidate> candidates,
  }) {
    if (!service.locateUnknownRepeatersEnabled) {
      _locatedRepeaterRefreshKey = '';
      if (_locatedRepeaterEstimates.isNotEmpty ||
          _prefixRepeaterEstimates.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _locatedRepeaterEstimates = const [];
              _prefixRepeaterEstimates = const [];
            });
          }
        });
      }
      return;
    }
    final requestId = service.locateRepeaterRecalculateRequests;
    final force = requestId != _seenLocatedRepeaterRecalculateRequest;
    final candidateKey = candidates
        .map(
          (candidate) =>
              '${_hex(candidate.publicKey)}:${candidate.pathBytes.join('-')}:'
              '${candidate.latitude}:${candidate.longitude}',
        )
        .join(',');
    final refreshKey = [
      requestId,
      service.licenseStatusRevision,
      connector.pathHashByteWidth,
      settings.sharedMessageHistoryMode.value,
      candidateKey,
    ].join('|');
    if (_locatedRepeaterRefreshBusy ||
        (!force && refreshKey == _locatedRepeaterRefreshKey)) {
      return;
    }
    _locatedRepeaterRefreshBusy = true;
    _locatedRepeaterRefreshKey = refreshKey;
    _seenLocatedRepeaterRecalculateRequest = requestId;
    _locatedRepeaterEstimates = const [];
    final searchPrefixRepeaters =
        force && requestId != _handledPrefixRepeaterSearchRequest;
    if (searchPrefixRepeaters) {
      _handledPrefixRepeaterSearchRequest = requestId;
    }
    unawaited(
      _refreshLocatedRepeaters(
        connector: connector,
        settings: settings,
        service: service,
        candidates: candidates,
        force: force,
        searchPrefixRepeaters: searchPrefixRepeaters,
      ),
    );
  }

  Future<void> _refreshLocatedRepeaters({
    required MeshCoreConnector connector,
    required AppSettings settings,
    required SettingsSectionsService service,
    required List<McoContactLocationCandidate> candidates,
    required bool force,
    required bool searchPrefixRepeaters,
  }) async {
    try {
      if (!await service.authorizeLocateRepeaters() || !mounted) return;
      final candidateKeys = candidates
          .where((candidate) => !candidate.hasRealLocation)
          .map((candidate) => _hex(candidate.publicKey).toLowerCase())
          .toSet();
      final stored = await _contactLocationEstimateStore.loadEstimates();
      if (!mounted) return;
      // Prefix-only repeaters are searched for on a manual recalculation alone;
      // every other refresh just shows what the last search stored.
      final storedPrefixRepeaters = stored
          .where((estimate) => estimate.isPrefixOnly)
          .toList(growable: false);
      if (!listEquals(_prefixRepeaterEstimates, storedPrefixRepeaters)) {
        setState(() => _prefixRepeaterEstimates = storedPrefixRepeaters);
      }
      final visibleStored = stored
          .where(
            (estimate) =>
                candidateKeys.contains(estimate.publicKeyHex.toLowerCase()),
          )
          .toList(growable: false);
      final storedKeys = visibleStored
          .map((estimate) => estimate.publicKeyHex.toLowerCase())
          .toSet();
      final missingKeys = candidateKeys.difference(storedKeys);
      if (!force && missingKeys.isEmpty) {
        if (!listEquals(_locatedRepeaterEstimates, visibleStored)) {
          setState(() => _locatedRepeaterEstimates = visibleStored);
        }
        return;
      }
      if (!force && visibleStored.isNotEmpty) {
        setState(() => _locatedRepeaterEstimates = visibleStored);
      }

      final targetCandidates = force
          ? candidates.where((candidate) => !candidate.hasRealLocation).toList()
          : candidates
                .where(
                  (candidate) => missingKeys.contains(
                    _hex(candidate.publicKey).toLowerCase(),
                  ),
                )
                .toList();
      final targetKeys = targetCandidates
          .map((candidate) => _hex(candidate.publicKey).toLowerCase())
          .toSet();
      final records = await ContactActionDataHelper.loadChannelRecords(
        connector,
        includeSharedHistory: settings.sharedMessageHistoryMode.includesChannels,
      );
      if (!mounted) return;
      final calculated = await service.calculateLocatedRepeaterEstimates(
        candidates: targetCandidates,
        records: records,
        nodes: ContactActionDataHelper.nodes(connector),
        isCancelled: () => !mounted,
      );
      if (!mounted || !service.locateUnknownRepeatersEnabled) return;
      await _contactLocationEstimateStore.saveContactLocations(
        candidates: candidates,
        estimates: calculated,
        clearEstimateKeys: targetKeys,
      );
      if (!mounted) return;
      if (searchPrefixRepeaters) {
        // Only this search looks past the window of loaded messages. The named
        // estimates above stay on [records] alone: older routes move them.
        final storedRecords =
            await ContactActionDataHelper.loadStoredChannelRecordsSince(
              connector,
              since: DateTime.now().subtract(service.unknownRepeaterLookback),
              isCancelled: () => !mounted,
            );
        if (!mounted) return;
        final prefixRepeaters = await service.calculateUnknownRepeaterEstimates(
          records: [...records, ...storedRecords],
          nodes: ContactActionDataHelper.nodes(connector, repeatersOnly: true),
          knownPublicKeys: ContactActionDataHelper.knownHopKeys(connector),
          contactType: advTypeRepeater,
          isCancelled: () => !mounted,
        );
        if (!mounted || !service.locateUnknownRepeatersEnabled) return;
        // Null is a search that did not finish: what is stored stays.
        if (prefixRepeaters != null) {
          await _contactLocationEstimateStore.replacePrefixEstimates(
            prefixRepeaters,
          );
          if (!mounted) return;
        }
      }
      final refreshed = await _contactLocationEstimateStore.loadEstimates();
      final visibleRefreshed = refreshed
          .where(
            (estimate) =>
                candidateKeys.contains(estimate.publicKeyHex.toLowerCase()),
          )
          .toList(growable: false);
      if (mounted) {
        setState(() {
          _locatedRepeaterEstimates = visibleRefreshed;
          _prefixRepeaterEstimates = refreshed
              .where((estimate) => estimate.isPrefixOnly)
              .toList(growable: false);
        });
      }
    } finally {
      _locatedRepeaterRefreshBusy = false;
      if (mounted &&
          service.locateUnknownRepeatersEnabled &&
          service.locateRepeaterRecalculateRequests !=
              _seenLocatedRepeaterRecalculateRequest) {
        setState(() {});
      }
    }
  }

  String _hex(Iterable<int> bytes) =>
      bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();

  LatLng _offsetGuessedPosition(
    LatLng anchor,
    Contact contact, {
    required double radiusMeters,
  }) {
    final seed = _guessSeed(contact.publicKey);
    final angle = ((seed & 0xFFFF) / 0x10000) * 2 * pi;
    final latOffsetDeg = (radiusMeters / 111320.0) * cos(angle);
    final lonScale = max(cos(anchor.latitude * pi / 180.0).abs(), 0.2);
    final lonOffsetDeg = (radiusMeters / (111320.0 * lonScale)) * sin(angle);
    return LatLng(
      anchor.latitude + latOffsetDeg,
      anchor.longitude + lonOffsetDeg,
    );
  }

  int _guessSeed(Uint8List publicKey) {
    var seed = 0x811C9DC5;
    for (final byte in publicKey) {
      seed ^= byte;
      seed = (seed * 0x01000193) & 0x7FFFFFFF;
    }
    return seed;
  }

  /// Estimates the free-space maximum LoRa range in km from the connected
  /// device's current radio parameters.  Returns null if parameters are unknown.
  double? _estimateLoRaRangeKm(MeshCoreConnector connector) {
    final freqHz = connector.currentFreqHz;
    final bwHz = connector.currentBwHz;
    final sf = connector.currentSf;
    final txPower = connector.currentTxPower;
    if (freqHz == null || bwHz == null || sf == null || txPower == null) {
      return null;
    }
    // LoRa receiver sensitivity = thermal noise + NF + required demod SNR
    const noiseFigureDb = 6.0;
    final thermalNoiseDbm = -174.0 + 10 * log(bwHz.toDouble()) / ln10;
    final sensitivityDbm =
        thermalNoiseDbm + noiseFigureDb + _sfToRequiredSnrDb(sf);
    // FSPL at max range equals link budget:
    //   FSPL = 20*log10(d_m) + 20*log10(f_hz) - 147.55
    final linkBudgetDb = txPower.toDouble() - sensitivityDbm;
    final exponent =
        (linkBudgetDb + 147.55 - 20 * log(freqHz.toDouble()) / ln10) / 20;
    return pow(10, exponent) / 1000;
  }

  double _sfToRequiredSnrDb(int sf) {
    switch (sf) {
      case 5:
        return -2.5;
      case 6:
        return -5.0;
      case 7:
        return -7.5;
      case 8:
        return -10.0;
      case 9:
        return -12.5;
      case 10:
        return -15.0;
      case 11:
        return -17.5;
      case 12:
        return -20.0;
      default:
        return -10.0;
    }
  }

  /// Removes anchors that have no neighbour within 2 * maxRangeKm.
  /// A node cannot be simultaneously in radio range of two points farther apart
  /// than twice the expected maximum range.
  List<LatLng> _filterConsistentAnchors(
    List<LatLng> anchors,
    double maxRangeKm,
  ) {
    const distance = Distance();
    final maxDistM = maxRangeKm * 2000;
    return anchors
        .where((a) => anchors.any((b) => b != a && distance(a, b) <= maxDistM))
        .toList();
  }

  List<Marker> _buildGuessedMarker(
    List<_GuessedLocation> guessed, {
    required bool showLabels,
    bool wardriveHighlightActive = false,
    Set<String> wardriveAnsweredKeys = const <String>{},
  }) {
    final markers = <Marker>[];
    final foregroundMarkers = <Marker>[];

    for (final guess in guessed) {
      if (guess.contact.type == advTypeChat && _isBuildingPathTrace) {
        continue;
      }

      final color = _getNodeColor(guess.contact.type);
      final opacity = _wardriveNodeOpacity(
        guess.contact,
        active: wardriveHighlightActive,
        answeredKeys: wardriveAnsweredKeys,
      );
      final marker = Marker(
        key: ValueKey('guess:${guess.contact.publicKeyHex}'),
        point: guess.position,
        width: 48,
        height: 48,
        child: GestureDetector(
          onLongPress: () => _isBuildingPathTrace
              ? _showNodeInfo(context, guess.contact)
              : null,
          onTap: () => _isBuildingPathTrace
              ? _addToPath(context, guess.contact, position: guess.position)
              : _showEstimatedNodeInfo(
                  context,
                  guess.contact,
                  guessedPosition: guess.position,
                ),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withValues(
                alpha: (guess.highConfidence ? 0.55 : 0.30) * opacity,
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: opacity),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3 * opacity),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.not_listed_location,
              color: Colors.white.withValues(alpha: opacity),
              size: 20,
            ),
          ),
        ),
      );

      final targetMarkers =
          _isMapHighlighted(guess.contact, answeredKeys: wardriveAnsweredKeys)
          ? foregroundMarkers
          : markers;
      targetMarkers.add(marker);

      if (showLabels) {
        targetMarkers.add(
          _buildNodeLabelMarker(
            point: guess.position,
            label: guess.contact.name,
          ),
        );
      }
    }
    return [...markers, ...foregroundMarkers];
  }

  List<Contact> _filterContactsBySettings(
    List<Contact> contacts,
    dynamic settings, {
    bool noLocations = false,
  }) {
    List<Contact> filtered = [];
    bool addContact = false;

    for (final contact in contacts) {
      addContact = false;
      if (!contact.hasLocation && !noLocations) {
        continue;
      }

      // Apply node type filters. The overlaps toggle is purely a visual
      // highlight (applied in _buildNodeMarkers) and no longer affects which
      // nodes are shown.
      if (contact.type == advTypeRepeater &&
          (settings.mapShowRepeaters ||
              _isBuildingPathTrace ||
              _neighborFocusActive)) {
        addContact = true;
      }
      if (contact.type == advTypeChat &&
          (settings.mapShowChatNodes || _isBuildingPathTrace)) {
        addContact = true;
      }
      if (contact.type != advTypeChat &&
          contact.type != advTypeRepeater &&
          (settings.mapShowOtherNodes || _isBuildingPathTrace)) {
        addContact = true;
      }

      if (contact.type == advTypeChat && _isBuildingPathTrace) {
        addContact = false;
      }

      if (addContact) {
        filtered.add(contact);
      }
    }
    return filtered;
  }

  List<Marker> _buildNodeMarkersCached(
    List<Contact> contacts,
    AppSettings settings,
    int batterySignature,
    _Freshness freshness,
    double timeFilterHours,
    bool keyPrefixEnabled,
    String keyPrefix,
    bool showDiscoveryContacts,
    int batteryChemistrySignature, {
    required bool showLabels,
    bool wardriveHighlightActive = false,
    bool wardriveDisableClustering = false,
    Set<String> wardriveAnsweredKeys = const <String>{},
  }) {
    final wardriveAnsweredSignature = wardriveHighlightActive
        ? Object.hashAllUnordered(wardriveAnsweredKeys)
        : 0;
    final visibleContactsSignature = Object.hashAll(
      contacts.map(
        (contact) =>
            Object.hash(_mapContactSignature(contact), _ageOf(contact)),
      ),
    );
    final pathTraceSignature = _isBuildingPathTrace
        ? Object.hash(
            Object.hashAll(_pathTrace),
            Object.hashAll(_pathTraceHopWidths),
          )
        : 0;
    // The overlap prefixes are cut at the node's hash width.
    final pathHashWidth = context.read<MeshCoreConnector>().pathHashByteWidth;
    final key = _NodeMarkersCacheKey(
      pathHashWidth: pathHashWidth,
      visibleContactsSignature: visibleContactsSignature,
      batterySignature: batterySignature,
      freshness: freshness,
      timeFilterHours: timeFilterHours,
      keyPrefixEnabled: keyPrefixEnabled,
      keyPrefix: keyPrefix,
      showDiscoveryContacts: showDiscoveryContacts,
      batteryChemistrySignature: batteryChemistrySignature,
      showLabels: showLabels,
      selectedKey: _selectedKey,
      zoom: _zoom,
      overlapsMode: settings.mapShowOverlaps,
      showRepeaters: settings.mapShowRepeaters,
      showChatNodes: settings.mapShowChatNodes,
      showOtherNodes: settings.mapShowOtherNodes,
      isBuildingPathTrace: _isBuildingPathTrace,
      clusterNodes: settings.mapClusterNodes,
      pathTraceSignature: pathTraceSignature,
      wardriveHighlightActive: wardriveHighlightActive,
      wardriveDisableClustering: wardriveDisableClustering,
      wardriveAnsweredSignature: wardriveAnsweredSignature,
      neighborFocusSignature: _neighborFocusSignature,
    );
    if (key != _nodeMarkersCacheKey) {
      _nodeMarkersCacheKey = key;
      _cachedNodeMarkers = List.unmodifiable(
        _buildNodeMarkers(
          contacts,
          settings,
          showLabels: showLabels,
          wardriveHighlightActive: wardriveHighlightActive,
          wardriveDisableClustering: wardriveDisableClustering,
          wardriveAnsweredKeys: wardriveAnsweredKeys,
        ),
      );
    }
    return _cachedNodeMarkers;
  }

  List<Marker> _buildNodeMarkers(
    List<Contact> contacts,
    settings, {
    required bool showLabels,
    bool wardriveHighlightActive = false,
    bool wardriveDisableClustering = false,
    Set<String> wardriveAnsweredKeys = const <String>{},
  }) {
    final markers = <Marker>[];
    final foregroundMarkers = <Marker>[];
    final filteredContacts = _filterContactsBySettings(contacts, settings);
    final overlapsMode = settings.mapShowOverlaps && !_isBuildingPathTrace;

    final overlapPrefixes = <String>{};
    if (overlapsMode) {
      final hopWidth = context
          .read<MeshCoreConnector>()
          .pathHashByteWidth
          .clamp(1, pubKeySize)
          .toInt();
      final counts = <String, int>{};
      for (final contact in filteredContacts) {
        if ((contact.type == advTypeRepeater || contact.type == advTypeRoom) &&
            contact.publicKey.length >= hopWidth) {
          final prefix = PathHelper.formatHopHex(
            contact.publicKey.sublist(0, hopWidth),
          );
          counts[prefix] = (counts[prefix] ?? 0) + 1;
        }
      }
      counts.forEach((prefix, count) {
        if (count > 1) overlapPrefixes.add(prefix);
      });
    }

    final overlapHopWidth = context
        .read<MeshCoreConnector>()
        .pathHashByteWidth
        .clamp(1, pubKeySize)
        .toInt();
    bool isOverlap(Contact contact) =>
        overlapsMode &&
        (contact.type == advTypeRepeater || contact.type == advTypeRoom) &&
        contact.publicKey.length >= overlapHopWidth &&
        overlapPrefixes.contains(
          PathHelper.formatHopHex(
            contact.publicKey.sublist(0, overlapHopWidth),
          ),
        );

    void addNode(Contact contact, {bool dot = false}) {
      final targetMarkers =
          _isMapHighlighted(contact, answeredKeys: wardriveAnsweredKeys)
          ? foregroundMarkers
          : markers;
      final overlap = isOverlap(contact);
      targetMarkers.add(
        _nodeMarker(
          contact,
          overlapsMode: overlap,
          dot: dot,
          wardriveHighlightActive: wardriveHighlightActive,
          wardriveAnsweredKeys: wardriveAnsweredKeys,
        ),
      );
      if (showLabels) {
        targetMarkers.add(
          _buildNodeLabelMarker(
            key: ValueKey('label:${contact.publicKeyHex}'),
            point: LatLng(contact.latitude!, contact.longitude!),
            label: overlap
                ? "${contact.publicKeyHex.substring(0, 2)}:${contact.name}"
                : contact.name,
          ),
        );
      }
    }

    if (!settings.mapClusterNodes ||
        _zoom >= _clusterOffZoom ||
        overlapsMode ||
        _isBuildingPathTrace ||
        wardriveHighlightActive ||
        _neighborFocusActive ||
        wardriveDisableClustering) {
      for (final contact in filteredContacts) {
        addNode(contact);
      }
    } else {
      // Grid clustering: bucket markers into roughly 64px screen cells at the
      // current zoom; cells with 2+ nodes render as a numbered cluster.
      final cellDeg = 360.0 / (256.0 * pow(2.0, _zoom)) * 64.0;
      final cells = <String, List<Contact>>{};
      for (final contact in filteredContacts) {
        final key =
            '${(contact.latitude! / cellDeg).floor()}:${(contact.longitude! / cellDeg).floor()}';
        (cells[key] ??= []).add(contact);
      }
      for (final cell in cells.values) {
        if (cell.length == 1) {
          addNode(cell.first, dot: true);
        } else {
          markers.add(_clusterMarker(cell));
        }
      }
    }

    return [...markers, ...foregroundMarkers];
  }

  double _wardriveNodeOpacity(
    Contact contact, {
    required bool active,
    required Set<String> answeredKeys,
  }) {
    var opacity = 1.0;
    if (_neighborFocusActive && contact.type == advTypeRepeater) {
      opacity = widget.neighborFocus!.opacityFor(contact);
    } else if (active &&
        !_isWardriveAnswered(contact, answeredKeys: answeredKeys)) {
      opacity = 0.3;
    }
    if (_shouldDimOutsidePathTrace(contact)) {
      opacity = min(opacity, 0.3);
    }
    return opacity;
  }

  void _openChannelMarkerSettings(MeshCoreConnector connector) {
    if (ChannelMarkerStyles.orderChannels(connector.channels).isEmpty) {
      _showMapSnackBar(
        content: Text(context.l10n.map_noChannelsAvailable),
      );
      return;
    }
    unawaited(
      showChannelMarkerSettings(context, connector, _channelMarkerStyles),
    );
  }

  bool _shouldDimOutsidePathTrace(Contact contact) {
    if (!_isBuildingPathTrace || contact.type != advTypeRepeater) {
      return false;
    }
    if (_pathTrace.isEmpty) return true;

    bool matchesAt(int offset, int width) {
      if (contact.publicKey.length < width ||
          offset + width > _pathTrace.length) {
        return false;
      }
      var matches = true;
      for (var index = 0; index < width; index++) {
        if (_pathTrace[offset + index] != contact.publicKey[index]) {
          matches = false;
          break;
        }
      }
      return matches;
    }

    final recordedBytes = _pathTraceHopWidths.fold<int>(
      0,
      (total, width) => total + width,
    );
    if (_pathTraceHopWidths.isNotEmpty &&
        recordedBytes == _pathTrace.length) {
      var offset = 0;
      for (final recordedWidth in _pathTraceHopWidths) {
        final width = recordedWidth.clamp(1, pubKeySize).toInt();
        if (matchesAt(offset, width)) return false;
        offset += width;
      }
      return true;
    }

    final width = _activePathHashWidth(context.read<MeshCoreConnector>());
    for (var offset = 0; offset + width <= _pathTrace.length; offset += width) {
      if (matchesAt(offset, width)) return false;
    }
    return true;
  }

  bool get _neighborFocusActive => widget.neighborFocus != null;

  int get _neighborFocusSignature => widget.neighborFocus?.signature ?? 0;

  bool _isNeighborFocusContact(Contact contact) {
    return widget.neighborFocus?.contains(contact) ?? false;
  }

  bool _isMapHighlighted(
    Contact contact, {
    required Set<String> answeredKeys,
  }) {
    return _isNeighborFocusContact(contact) ||
        _isWardriveAnswered(contact, answeredKeys: answeredKeys);
  }

  bool _isWardriveAnswered(
    Contact contact, {
    required Set<String> answeredKeys,
  }) {
    return answeredKeys.any(
      (answeredKey) => _publicKeysMatch(contact.publicKeyHex, answeredKey),
    );
  }

  bool _publicKeysMatch(String first, String second) {
    return NeighborMapFocus.publicKeysMatch(first, second);
  }

  List<WardriveSample> _selectedWardriveCoverageSamples(
    WardriveService wardrive,
  ) {
    final selectedHash = _selectedWardriveCoverageHash;
    final selectedPrecision = _selectedWardriveCoveragePrecision;
    if (selectedHash == null ||
        selectedPrecision == null ||
        selectedPrecision != wardrive.coveragePrecision) {
      return const <WardriveSample>[];
    }

    return wardrive.recentSamples
        .where(
          (sample) =>
              WardriveCoverageHelper.coverageHashForSample(
                sample,
                precision: selectedPrecision,
              ) ==
              selectedHash,
        )
        .toList();
  }

  Set<String> _wardriveResponderKeysFromSamples(List<WardriveSample> samples) {
    return samples
        .where((sample) => sample.pingSuccess == true)
        .map(_wardriveResponderKeyFromSample)
        .where((key) => key.isNotEmpty)
        .map((key) => key.toLowerCase())
        .toSet();
  }

  String _wardriveResponderKeyFromSample(WardriveSample sample) {
    if (sample.publicKeyHex.isNotEmpty) return sample.publicKeyHex;
    return sample.path ?? '';
  }

  bool _isWardriveRepeaterCoverageVisible(Contact repeater) {
    return _wardriveCoverageRepeaterKeys.any(
      (key) => _publicKeysMatch(repeater.publicKeyHex, key),
    );
  }

  void _toggleWardriveRepeaterCoverage(
    Contact repeater,
    WardriveService wardrive,
  ) {
    final key = repeater.publicKeyHex.toLowerCase();
    var shouldShowWardrivePanel = false;
    setState(() {
      _clearSelectedWardriveCoverage();
      if (_isWardriveRepeaterCoverageVisible(repeater)) {
        _wardriveCoverageRepeaterKeys.removeWhere(
          (selected) => _publicKeysMatch(selected, key),
        );
      } else {
        _wardriveCoverageRepeaterKeys.add(key);
        _wardrivePanelCollapsed = true;
        shouldShowWardrivePanel = true;
      }
    });
    if (shouldShowWardrivePanel) {
      wardrive.showMapState();
    }
  }

  List<WardriveSample> _wardriveRepeaterCoverageSamples(
    WardriveService wardrive,
  ) {
    if (_wardriveCoverageRepeaterKeys.isEmpty) {
      return const <WardriveSample>[];
    }
    return wardrive.recentSamples.where((sample) {
      if (sample.pingSuccess != true) return false;
      final sampleKey = _wardriveResponderKeyFromSample(sample);
      if (sampleKey.isEmpty) return false;
      return _wardriveCoverageRepeaterKeys.any(
        (selectedKey) => _publicKeysMatch(sampleKey, selectedKey),
      );
    }).toList();
  }

  List<Polyline> _buildWardriveRepeaterCoveragePolylines(
    List<WardriveSample> samples,
    List<Contact> contacts,
  ) {
    final repeaters = contacts
        .where(
          (contact) =>
              contact.type == advTypeRepeater &&
              contact.hasLocation &&
              _isWardriveRepeaterCoverageVisible(contact),
        )
        .toList();
    if (repeaters.isEmpty) return const <Polyline>[];

    final polylines = <Polyline>[];
    for (final sample in samples) {
      final sampleKey = _wardriveResponderKeyFromSample(sample);
      if (sampleKey.isEmpty) continue;
      final repeater = repeaters
          .where((contact) => _publicKeysMatch(contact.publicKeyHex, sampleKey))
          .firstOrNull;
      if (repeater == null) continue;

      polylines.add(
        Polyline(
          points: [
            LatLng(repeater.latitude!, repeater.longitude!),
            LatLng(sample.latitude, sample.longitude),
          ],
          strokeWidth: 2.5,
          color: MapPalette.online.withValues(alpha: 0.9),
        ),
      );
    }
    return polylines;
  }

  void _selectWardriveCoverageAt(WardriveService wardrive, LatLng point) {
    final block = _wardriveCoverageBlockAt(wardrive, point);
    if (block == null) {
      if (_selectedWardriveCoverageHash != null) {
        setState(_clearSelectedWardriveCoverage);
      }
      return;
    }

    setState(() {
      _selectedWardriveCoverageHash = block.hash;
      _selectedWardriveCoveragePrecision = block.precision;
    });
  }

  Future<void> _handleMapLongPress({
    required MeshCoreConnector connector,
    required WardriveService wardrive,
    required LatLng point,
    required Offset globalPosition,
  }) async {
    final handled = await _showWardriveCoverageBlockMenu(
      wardrive: wardrive,
      point: point,
      globalPosition: globalPosition,
    );
    if (handled || !mounted) return;

    _showShareMarkerAtPositionSheet(
      context: context,
      connector: connector,
      position: point,
    );
  }

  Future<bool> _showWardriveCoverageBlockMenu({
    required WardriveService wardrive,
    required LatLng point,
    required Offset globalPosition,
  }) async {
    final block = _wardriveCoverageBlockAt(wardrive, point);
    if (block == null) return false;

    final overlay = Overlay.of(context).context.findRenderObject();
    if (overlay is! RenderBox) return false;
    final selected = await showMenu<_WardriveCoverageBlockAction>(
      context: context,
      position: RelativeRect.fromRect(
        Rect.fromPoints(globalPosition, globalPosition),
        Offset.zero & overlay.size,
      ),
      items: [
        PopupMenuItem(
          value: _WardriveCoverageBlockAction.delete,
          child: Row(
            children: [
              Icon(
                Icons.delete_outline,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(width: 8),
              Text(context.l10n.map_wardriveDeleteBlock),
            ],
          ),
        ),
      ],
    );
    if (!mounted || selected == null) return true;

    switch (selected) {
      case _WardriveCoverageBlockAction.delete:
        final removed = await wardrive.deleteSamplesForCoverageHash(
          coverageHash: block.hash,
          coveragePrecision: block.precision,
        );
        if (!mounted) return true;
        if (removed > 0) {
          setState(_clearSelectedWardriveCoverage);
        }
        return true;
    }
  }

  _WardriveCoverageBlock? _wardriveCoverageBlockAt(
    WardriveService wardrive,
    LatLng point,
  ) {
    if (!wardrive.hasMapState || wardrive.recentSamples.isEmpty) return null;

    final precision = wardrive.coveragePrecision;
    final hash = WardriveCoverageHelper.coverageHashForCoordinates(
      point.latitude,
      point.longitude,
      precision: precision,
    );
    final samples = wardrive.recentSamples.where(
      (sample) =>
          sample.pingSuccess != null &&
          WardriveCoverageHelper.coverageHashForSample(
                sample,
                precision: precision,
              ) ==
              hash,
    );
    if (samples.isEmpty) return null;
    return _WardriveCoverageBlock(hash: hash, precision: precision);
  }

  void _clearSelectedWardriveCoverage() {
    _selectedWardriveCoverageHash = null;
    _selectedWardriveCoveragePrecision = null;
  }

  void _focusWardriveResponder(
    MeshCoreConnector connector,
    WardriveDiscoveryResult result,
  ) {
    final contact = connector.allContactsUnfiltered
        .where(
          (contact) =>
              _publicKeysMatch(contact.publicKeyHex, result.publicKeyHex),
        )
        .firstOrNull;
    if (contact == null || !contact.hasLocation) {
      _showMapSnackBar(
        content: Text(context.l10n.map_wardriveRepNoLocation),
      );
      return;
    }

    _moveMapToWardrivePoint(LatLng(contact.latitude!, contact.longitude!));
  }

  void _moveMapToWardrivePoint(LatLng point) {
    final zoom = _mapController.camera.zoom;
    final offsetPixels = _wardriveVisibleAreaOffsetPixels();

    _mapController.move(
      _latLngWithVerticalPixelOffset(point, zoom, offsetPixels),
      zoom,
    );
  }

  double _wardriveVisibleAreaOffsetPixels() {
    final mapHeight = _heightForKey(_mapBodyKey);
    final panelHeight = _heightForKey(_wardrivePanelKey);
    if (mapHeight == null || panelHeight == null) return 0;
    final coveredBottom = (panelHeight + _wardrivePanelBottomInset)
        .clamp(0.0, mapHeight)
        .toDouble();
    // Center the selected point in the visible vertical area above the panel.
    return coveredBottom / 2;
  }

  double? _heightForKey(GlobalKey key) {
    final renderObject = key.currentContext?.findRenderObject();
    if (renderObject is RenderBox && renderObject.hasSize) {
      return renderObject.size.height;
    }
    return null;
  }

  LatLng _latLngWithVerticalPixelOffset(
    LatLng point,
    double zoom,
    double offsetPixels,
  ) {
    const tileSize = 256.0;
    final scale = tileSize * pow(2.0, zoom);
    final sinLat = sin(point.latitude * pi / 180).clamp(-0.9999, 0.9999);
    final pointY = (0.5 - log((1 + sinLat) / (1 - sinLat)) / (4 * pi)) * scale;

    // Move the map center south in Mercator pixels, so the selected responder
    // appears above center and not hidden behind the wardrive panel.
    final centerY = pointY + offsetPixels;
    final mercatorN = pi - 2 * pi * centerY / scale;
    final centerLat = 180 / pi * atan((exp(mercatorN) - exp(-mercatorN)) / 2);
    return LatLng(centerLat, point.longitude);
  }

  LatLng? _selfDisplayPosition(
    MeshCoreConnector connector,
    WardriveService wardrive,
  ) {
    final phoneLat = wardrive.lastPhoneLatitude;
    final phoneLon = wardrive.lastPhoneLongitude;
    if (wardrive.usesPhoneLocationForDisplay &&
        phoneLat != null &&
        phoneLon != null) {
      // Wardrive/manual discovery use phone GPS only as a local map position;
      // do not write it into the node advert or persisted node coordinates.
      return LatLng(phoneLat, phoneLon);
    }
    if (wardrive.hasMapState) {
      return MapLocationHelper.nodeLocation(connector);
    }
    if (_preferredMapLocation != null) return _preferredMapLocation;

    final selfLat = connector.selfLatitude;
    final selfLon = connector.selfLongitude;
    if (selfLat == null || selfLon == null) return null;
    return LatLng(selfLat, selfLon);
  }

  List<Polyline> _buildWardriveDiscoveryPolylines(
    LatLng? selfPoint,
    List<Contact> contacts,
    Set<String> answeredKeys,
    WardriveService wardrive,
  ) {
    if (selfPoint == null || answeredKeys.isEmpty) {
      return const <Polyline>[];
    }

    final polylines = <Polyline>[];
    for (final contact in contacts.where(
      (contact) =>
          contact.hasLocation &&
          _isWardriveAnswered(contact, answeredKeys: answeredKeys),
    )) {
      final contactPoint = LatLng(contact.latitude!, contact.longitude!);
      final isIgnored = wardrive.isRepeaterIgnored(contact.publicKeyHex);
      polylines.addAll(
        _buildWardriveResponderLine(
          selfPoint,
          contactPoint,
          isIgnored: isIgnored,
        ),
      );
    }
    return polylines;
  }

  List<Polyline> _buildWardriveResponderLine(
    LatLng from,
    LatLng to, {
    required bool isIgnored,
  }) {
    if (!isIgnored) {
      return [
        Polyline(
          points: [from, to],
          strokeWidth: 2.5,
          color: Colors.purpleAccent.withValues(alpha: 0.85),
        ),
      ];
    }

    final polylines = <Polyline>[];
    const segments = 16;
    for (var i = 0; i < segments; i += 2) {
      final start = i / segments;
      final end = (i + 1) / segments;
      polylines.add(
        Polyline(
          points: [
            _interpolateLatLng(from, to, start),
            _interpolateLatLng(from, to, end),
          ],
          strokeWidth: 2.5,
          color: Colors.redAccent.withValues(alpha: 0.9),
        ),
      );
    }
    return polylines;
  }

  LatLng _interpolateLatLng(LatLng from, LatLng to, double t) {
    return LatLng(
      from.latitude + (to.latitude - from.latitude) * t,
      from.longitude + (to.longitude - from.longitude) * t,
    );
  }

  Marker _nodeMarker(
    Contact contact, {
    bool overlapsMode = false,
    bool dot = false,
    bool selected = false,
    bool wardriveHighlightActive = false,
    Set<String> wardriveAnsweredKeys = const <String>{},
  }) {
    final age = _ageOf(contact);
    final baseColor = overlapsMode
        ? MapPalette.batteryLow
        : _markerColor(contact);
    final stale = age == _NodeAge.stale;
    final online = age == _NodeAge.online;
    final opacity = _wardriveNodeOpacity(
      contact,
      active: wardriveHighlightActive,
      answeredKeys: wardriveAnsweredKeys,
    );
    final size = selected ? 46.0 : (dot ? 22.0 : 40.0);
    return Marker(
      key: ValueKey('node:${contact.publicKeyHex}'),
      point: LatLng(contact.latitude!, contact.longitude!),
      width: size,
      height: size,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onLongPress: () =>
            _isBuildingPathTrace ? _showNodeInfo(context, contact) : null,
        onTap: () => _isBuildingPathTrace
            ? _addToPath(context, contact)
            : _showNodeInfo(context, contact),
        child: Center(
          child: dot && !selected
              ? Container(
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: baseColor.withValues(alpha: opacity),
                    border: Border.all(
                      color: MapPalette.markerOutline.withValues(
                        alpha: opacity,
                      ),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: MapPalette.markerShadow.withValues(
                          alpha: opacity,
                        ),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                )
              : Opacity(
                  opacity: opacity,
                  child: _buildNodeMarkerWidget(
                    color: baseColor,
                    icon: _getNodeIcon(contact.type),
                    iconSlot: mapMarkerSlotForNodeType(contact.type),
                    selected: selected,
                    stale: stale,
                    online: online,
                  ),
                ),
        ),
      ),
    );
  }

  Marker _clusterMarker(List<Contact> members) {
    final count = members.length;
    double lat = 0, lon = 0;
    var online = 0;
    for (final member in members) {
      lat += member.latitude!;
      lon += member.longitude!;
      if (_ageOf(member) == _NodeAge.online) online++;
    }
    final center = LatLng(lat / count, lon / count);
    final size = count >= 50
        ? 54.0
        : count >= 16
        ? 50.0
        : count >= 6
        ? 46.0
        : 42.0;
    return Marker(
      key: ValueKey('cluster:${members.first.publicKeyHex}:$count'),
      point: center,
      width: size,
      height: size,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _zoomToCluster(members),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: MapPalette.cluster,
            border: Border.all(color: MapPalette.markerOutline, width: 3),
            boxShadow: const [
              BoxShadow(
                color: MapPalette.markerShadow,
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$count',
                style: MeshTheme.mono(
                  fontSize: count >= 100 ? 11.5 : 13.5,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              if (online > 0)
                Container(
                  width: 7,
                  height: 7,
                  margin: const EdgeInsets.only(top: 1),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: MapPalette.online,
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _zoomToCluster(List<Contact> members) {
    HapticFeedback.selectionClick();
    var minLat = double.infinity, maxLat = -double.infinity;
    var minLon = double.infinity, maxLon = -double.infinity;
    for (final member in members) {
      minLat = min(minLat, member.latitude!);
      maxLat = max(maxLat, member.latitude!);
      minLon = min(minLon, member.longitude!);
      maxLon = max(maxLon, member.longitude!);
    }
    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: LatLngBounds(LatLng(minLat, minLon), LatLng(maxLat, maxLon)),
        padding: const EdgeInsets.all(72),
        maxZoom: 16,
      ),
    );
  }

  Widget _buildNodeMarkerWidget({
    required Color color,
    required IconData icon,
    ThemeIconSlot? iconSlot,
    bool selected = false,
    bool stale = false,
    bool online = false,
  }) {
    final statusColor = online
        ? MapPalette.online
        : stale
        ? MapPalette.offline
        : MapPalette.stale;
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          width: selected ? 44 : 36,
          height: selected ? 44 : 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? MapPalette.selected : color,
            border: Border.all(
              color: MapPalette.markerOutline,
              width: selected ? 3 : 2.5,
            ),
            boxShadow: [
              const BoxShadow(
                color: MapPalette.markerShadow,
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
              if (selected)
                BoxShadow(
                  color: MapPalette.selected.withValues(alpha: 0.75),
                  blurRadius: 14,
                  spreadRadius: 3,
                ),
            ],
          ),
          alignment: Alignment.center,
          child: iconSlot == null
              ? Icon(icon, color: Colors.white, size: selected ? 22 : 19)
              : ThemedIcon(
                  iconSlot,
                  fallback: icon,
                  color: Colors.white,
                  size: selected ? 22 : 19,
                ),
        ),
        Positioned(
          right: selected ? -1 : -2,
          bottom: selected ? 0 : -2,
          child: Container(
            width: selected ? 13 : 12,
            height: selected ? 13 : 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: statusColor,
              border: Border.all(color: MapPalette.panelDark, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  List<Polyline> _buildWardriveCoveragePolylines(
    List<WardriveSample> samples,
    List<Contact> contacts,
  ) {
    final latestSampleByResponder = <String, WardriveSample>{};
    for (final sample in samples) {
      if (sample.pingSuccess != true) continue;
      final key = _wardriveResponderKeyFromSample(sample).toLowerCase();
      if (key.isEmpty) continue;
      final existing = latestSampleByResponder[key];
      if (existing == null || sample.timestamp.isAfter(existing.timestamp)) {
        latestSampleByResponder[key] = sample;
      }
    }

    final polylines = <Polyline>[];
    for (final entry in latestSampleByResponder.entries) {
      final contact = contacts
          .where(
            (contact) =>
                contact.hasLocation &&
                _publicKeysMatch(contact.publicKeyHex, entry.key),
          )
          .firstOrNull;
      if (contact == null) continue;

      final sample = entry.value;
      polylines.add(
        Polyline(
          points: [
            LatLng(sample.latitude, sample.longitude),
            LatLng(contact.latitude!, contact.longitude!),
          ],
          strokeWidth: 2.5,
          color: Colors.purpleAccent.withValues(alpha: 0.85),
        ),
      );
    }
    return polylines;
  }

  Marker _buildNodeLabelMarker({
    required LatLng point,
    required String label,
    Key? key,
  }) {
    return Marker(
      key: key,
      point: point,
      width: 120,
      height: 24,
      alignment: Alignment.topCenter,
      child: IgnorePointer(
        child: Transform.translate(
          offset: const Offset(0, -20),
          child: FittedBox(
            fit: BoxFit.contain,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: MapPalette.panelDark,
                borderRadius: BorderRadius.circular(MeshRadii.xs),
                border: Border.all(color: MapPalette.border),
                boxShadow: const [
                  BoxShadow(
                    color: MapPalette.markerShadow,
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MeshTheme.mono(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: MapPalette.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getNodeColor(int type) {
    switch (type) {
      case advTypeChat:
        return MapPalette.selected;
      case advTypeRepeater:
        return MapPalette.repeater;
      case advTypeRoom:
        return MapPalette.router;
      case advTypeSensor:
        return MapPalette.sensor;
      default:
        return MapPalette.offline;
    }
  }

  Color _markerColor(Contact contact) {
    switch (contact.type) {
      case advTypeRepeater:
        return MapPalette.repeater;
      case advTypeRoom:
        return MapPalette.router;
      case advTypeSensor:
        return MapPalette.sensor;
      default:
        return _ageColor(_ageOf(contact));
    }
  }

  IconData _getNodeIcon(int type) {
    switch (type) {
      case advTypeChat:
        return Icons.person;
      case advTypeRepeater:
        return Icons.router;
      case advTypeRoom:
        return Icons.meeting_room;
      case advTypeSensor:
        return Icons.sensors;
      default:
        return Icons.device_unknown;
    }
  }

  Widget _buildLegendItem(IconData? icon, String label, Color color, {Widget? image}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          image ?? Icon(icon, size: 15, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: MapPalette.textSecondaryOn(Theme.of(context).brightness),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Color _ageColor(_NodeAge age) {
    switch (age) {
      case _NodeAge.online:
        return MapPalette.online;
      case _NodeAge.recent:
        return MapPalette.stale;
      case _NodeAge.stale:
        return MapPalette.textMuted;
    }
  }

  String _ageLabel(_NodeAge age) {
    switch (age) {
      case _NodeAge.online:
        return context.l10n.map_online;
      case _NodeAge.recent:
        return context.l10n.map_recent;
      case _NodeAge.stale:
        return context.l10n.map_stale;
    }
  }

  void _toggleNodeFiltersExpanded() {
    final expanded = !_nodeFiltersExpanded;
    setState(() => _nodeFiltersExpanded = expanded);
    unawaited(
      PrefsManager.instance.setBool(_nodeFiltersExpandedKey, expanded),
    );
  }

  Widget _buildTopOverlay(
    BuildContext context, {
    required MapSourceOption mapSource,
    required MeshCoreConnector connector,
    required AppSettingsService settingsService,
    required List<Contact> allContacts,
    required List<_GuessedLocation> guessedLocations,
    required int visibleCount,
    required int onlineCount,
    required int repeaterCount,
    required int hiddenCount,
    required int pinCount,
  }) {
    final settings = settingsService.settings;
    final hasQuery = _searchQuery.trim().isNotEmpty;
    final mcoF7 = mapSource == MapSourceOption.online ? const <McoF1>[] :
      _mcoF0?.b(_searchQuery, settings.mapTimeFilterHours, _freshness.index, DateTime.now()) ?? const <McoF1>[];
    final brightness = Theme.of(context).brightness;
    final panelColor = MapPalette.panelOn(brightness);
    final panelBorder = MapPalette.borderOn(brightness);
    final panelTextPrimary = MapPalette.textPrimaryOn(brightness);
    final panelTextSecondary = MapPalette.textSecondaryOn(brightness);
    return Positioned(
      top: 8,
      left: 12,
      right: 12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Material(
                  color: panelColor,
                  shape: StadiumBorder(side: BorderSide(color: panelBorder)),
                  clipBehavior: Clip.antiAlias,
                  child: TextField(
                    controller: _searchController,
                    focusNode: _searchFocus,
                    decoration: InputDecoration(
                      hintText: context.l10n.map_searchHint,
                      hintStyle: TextStyle(color: panelTextSecondary),
                      prefixIcon: Icon(
                        Icons.search,
                        size: 20,
                        color: panelTextPrimary,
                      ),
                      suffixIcon: hasQuery
                          ? IconButton(
                              color: panelTextPrimary,
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () {
                                setState(() {
                                  _searchDebounce?.cancel();
                                  _searchQuery = '';
                                  _searchController.clear();
                                });
                              },
                            )
                          : null,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 12,
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 14,
                      color: panelTextPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    cursorColor: MapPalette.selected,
                    onChanged: (value) {
                      // The list under the field is drawn by the whole map,
                      // so it follows the typing once it pauses.
                      _searchDebounce?.cancel();
                      _searchDebounce = Timer(_searchDelay, () {
                        _searchDebounce = null;
                        if (!mounted || _searchQuery == value) return;
                        setState(() => _searchQuery = value);
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Material(
                color: panelColor,
                shape: StadiumBorder(side: BorderSide(color: panelBorder)),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => setState(() => _statsExpanded = !_statsExpanded),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 11,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.hub,
                          size: 15,
                          color: MapPalette.selected,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$visibleCount',
                          style: MeshTheme.mono(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: panelTextPrimary,
                          ),
                        ),
                        const SizedBox(width: 2),
                        AnimatedRotation(
                          turns: _statsExpanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 200),
                          child: Icon(
                            Icons.expand_more,
                            size: 16,
                            color: panelTextPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (networkMapAvailable) ...[
            _buildMapSourceSwitch(context, mapSource),
            const SizedBox(height: 6),
          ],
          LayoutBuilder(
            builder: (context, constraints) {
              final chips = <Widget>[
                _mapChip(
                  label: context.l10n.listFilter_filters,
                  selected: _nodeFiltersExpanded,
                  showCheckmark: false,
                  onTap: _toggleNodeFiltersExpanded,
                ),
                if (_nodeFiltersExpanded) ...[
                  _mapChip(
                    label: context.l10n.time_allTime,
                    selected: _freshness == _Freshness.all,
                    onTap: () => setState(() => _freshness = _Freshness.all),
                  ),
                  _mapChip(
                    label: context.l10n.map_online,
                    selected: _freshness == _Freshness.online,
                    color: MapPalette.online,
                    onTap: () =>
                        setState(() => _freshness = _Freshness.online),
                  ),
                  _mapChip(
                    label: context.l10n.map_recent,
                    selected: _freshness == _Freshness.recent,
                    color: MapPalette.stale,
                    onTap: () =>
                        setState(() => _freshness = _Freshness.recent),
                  ),
                  _mapChip(
                    label: context.l10n.map_stale,
                    selected: _freshness == _Freshness.stale,
                    color: MapPalette.offline,
                    onTap: () =>
                        setState(() => _freshness = _Freshness.stale),
                  ),
                  _mapChip(
                    label: context.l10n.map_repeaters,
                    selected: settings.mapShowRepeaters,
                    color: MapPalette.repeater,
                    onTap: () => settingsService.setMapShowRepeaters(
                      !settings.mapShowRepeaters,
                    ),
                  ),
                  _mapChip(
                    label: context.l10n.map_chatNodes,
                    selected: settings.mapShowChatNodes,
                    color: MapPalette.selected,
                    onTap: () => settingsService.setMapShowChatNodes(
                      !settings.mapShowChatNodes,
                    ),
                  ),
                  _mapChip(
                    label: context.l10n.map_groupChip,
                    selected: settings.mapClusterNodes,
                    color: MapPalette.cluster,
                    onTap: () => settingsService.setMapClusterNodes(
                      !settings.mapClusterNodes,
                    ),
                  ),
                  if (_mcoF0 case final source?) _mapChip(label: source.e, selected: source.c,
                    color: source.f, onTap: () => source.d(!source.c)),
                ],
              ];

              if (constraints.maxWidth < 600) {
                return Wrap(runSpacing: 6, children: chips);
              }

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: chips),
              );
            },
          ),
          if (hasQuery)
            Column(children: [
              _buildSearchResults(context, allContacts, guessedLocations, allowEmpty: mcoF7.isEmpty),
              if (_mcoF0 case final source? when mcoF7.isNotEmpty)
                mcoF3(context, source, mcoF7, (item) {
                  _searchFocus.unfocus();
                  _mapController.move(LatLng(item.c, item.d), max(_zoom, 14));
                  mcoF2(context, source, item);
                }),
            ])
          else if (_statsExpanded)
            Align(
              alignment: Alignment.centerRight,
              child: _buildStatsCard(
                context,
                settings: settings,
                visibleCount: visibleCount,
                onlineCount: onlineCount,
                repeaterCount: repeaterCount,
                hiddenCount: hiddenCount,
                pinCount: pinCount,
                guessedCount: guessedLocations.length,
              ),
            ),
        ],
      ),
    );
  }

  /// Count restrictions, not display modes such as clustering or overlaps.
  /// This uses only settings: no contact scans, timers or persistence writes.
  int _activeFilterCount(AppSettings settings) =>
      (_freshness != _Freshness.all ? 1 : 0) +
      (settings.mapTimeFilterHours > 0 ? 1 : 0) +
      (settings.mapKeyPrefixEnabled && settings.mapKeyPrefix.trim().isNotEmpty
          ? 1
          : 0) +
      (!settings.mapShowChatNodes ? 1 : 0) +
      (!settings.mapShowRepeaters ? 1 : 0) +
      (!settings.mapShowOtherNodes ? 1 : 0) +
      (!settings.mapShowMarkers ? 1 : 0) +
      (!settings.mapShowGuessedLocations ? 1 : 0) +
      (!settings.mapShowDiscoveryContacts ? 1 : 0);

  Widget _buildMapSourceSwitch(BuildContext context, MapSourceOption source) {
    final l10n = context.l10n;
    final brightness = Theme.of(context).brightness;
    return Material(
      color: MapPalette.panelOn(brightness),
      shape: StadiumBorder(
        side: BorderSide(color: MapPalette.borderOn(brightness)),
      ),
      clipBehavior: Clip.antiAlias,
      child: SegmentedButton<MapSourceOption>(
        showSelectedIcon: false,
        style: SegmentedButton.styleFrom(
          minimumSize: const Size(0, 46),
          side: BorderSide.none,
          foregroundColor: MapPalette.textSecondaryOn(brightness),
          selectedForegroundColor: MapPalette.textPrimaryOn(brightness),
          selectedBackgroundColor: MapPalette.selected.withValues(alpha: 0.34),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        segments: [
          ButtonSegment(
            value: MapSourceOption.local,
            icon: const Icon(Icons.radio, size: 20),
            label: Text(l10n.networkMap_sourceLocal),
            tooltip: l10n.networkMap_sourceLocalHint,
          ),
          ButtonSegment(
            value: MapSourceOption.online,
            icon: const Icon(Icons.public, size: 20),
            label: Text(l10n.networkMap_sourceOnline),
            tooltip: l10n.networkMap_sourceOnlineHint,
          ),
          ButtonSegment(
            value: MapSourceOption.both,
            icon: const Icon(Icons.layers, size: 20),
            label: Text(l10n.networkMap_sourceBoth),
            tooltip: l10n.networkMap_sourceBothHint,
          ),
        ],
        selected: {source},
        onSelectionChanged: (selection) {
          HapticFeedback.selectionClick();
          _setMapSource(selection.first);
        },
      ),
    );
  }

  Widget _buildOnlineHint(BuildContext context, NetworkMapLoadState state) {
    final zoomIn = state == NetworkMapLoadState.zoomIn;
    return Positioned(
      left: 16,
      right: 88,
      bottom: 16,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(zoomIn ? Icons.zoom_in : Icons.cloud_off, size: 26),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  zoomIn
                      ? context.l10n.networkMap_zoomInHint
                      : context.l10n.networkMap_loadFailed,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mapChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
    Color? color,
    bool showCheckmark = true,
  }) {
    final accent = color ?? MapPalette.selected;
    final brightness = Theme.of(context).brightness;
    final panelColor = MapPalette.panelOn(brightness);
    final panelBorder = MapPalette.borderOn(brightness);
    final panelTextPrimary = MapPalette.textPrimaryOn(brightness);
    final panelTextSecondary = MapPalette.textSecondaryOn(brightness);
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: Material(
        color: selected
            ? Color.alphaBlend(accent.withValues(alpha: 0.34), panelColor)
            : panelColor,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected ? accent : panelBorder,
            width: selected ? 1.5 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected && showCheckmark) ...[
                  Icon(Icons.check, size: 13, color: panelTextPrimary),
                  const SizedBox(width: 4),
                ],
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: selected ? panelTextPrimary : panelTextSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults(
    BuildContext context,
    List<Contact> allContacts,
    List<_GuessedLocation> guessedLocations, {bool allowEmpty = true}
  ) {
    final query = _searchQuery.trim().toLowerCase();
    final matches =
        allContacts.where((c) => matchesContactQuery(c, query)).toList()
          ..sort((a, b) {
            if (a.hasLocation != b.hasLocation) {
              return a.hasLocation ? -1 : 1;
            }
            return b.lastHeard.compareTo(a.lastHeard);
          });
    final results = matches.take(8).toList();
    if (results.isEmpty && !allowEmpty) { return const SizedBox.shrink(); }
    final brightness = Theme.of(context).brightness;
    final panelColor = MapPalette.panelOn(brightness);
    final panelBorder = MapPalette.borderOn(brightness);
    final panelTextPrimary = MapPalette.textPrimaryOn(brightness);
    final panelTextSecondary = MapPalette.textSecondaryOn(brightness);
    final panelTextMuted = MapPalette.textMutedOn(brightness);
    return Container(
      margin: const EdgeInsets.only(top: 6),
      constraints: const BoxConstraints(maxHeight: 300),
      decoration: BoxDecoration(
        color: panelColor,
        borderRadius: BorderRadius.circular(MeshRadii.md),
        border: Border.all(color: panelBorder),
        boxShadow: const [
          BoxShadow(
            color: MapPalette.markerShadow,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: results.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                context.l10n.map_noResults,
                style: TextStyle(color: panelTextSecondary, fontSize: 13),
              ),
            )
          : ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(vertical: 4),
              itemCount: results.length,
              separatorBuilder: (_, _) =>
                  Divider(height: 1, color: panelBorder),
              itemBuilder: (context, index) {
                final c = results[index];
                final color = _getNodeColor(c.type);
                return InkWell(
                  onTap: () => _onSearchResultTap(c, guessedLocations),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Icon(_getNodeIcon(c.type), size: 18, color: color),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c.name,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: panelTextPrimary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                c.publicKeyHex.substring(0, 12),
                                style: MeshTheme.mono(
                                  fontSize: 10.5,
                                  color: panelTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (c.hasLocation)
                          Icon(
                            Icons.chevron_right,
                            size: 18,
                            color: panelTextSecondary,
                          )
                        else
                          Text(
                            context.l10n.map_noGps.toUpperCase(),
                            style: MeshTheme.accentLabel(
                              color: panelTextMuted,
                              fontSize: 8.5,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  void _onSearchResultTap(
    Contact contact,
    List<_GuessedLocation> guessedLocations,
  ) {
    if (contact.hasLocation) {
      _selectNode(contact);
      _mapController.move(
        LatLng(contact.latitude!, contact.longitude!),
        max(_zoom, 14),
      );
      return;
    }
    _GuessedLocation? guess;
    for (final g in guessedLocations) {
      if (g.contact.publicKeyHex == contact.publicKeyHex) {
        guess = g;
        break;
      }
    }
    if (guess != null) {
      _selectNode(contact, guessedPosition: guess.position);
      _mapController.move(guess.position, max(_zoom, 13));
    } else {
      setState(() {
        _searchDebounce?.cancel();
        _searchQuery = '';
        _searchController.clear();
        _searchFocus.unfocus();
      });
      _showNodeInfo(context, contact);
    }
  }

  Widget _buildStatsCard(
    BuildContext context, {
    required dynamic settings,
    required int visibleCount,
    required int onlineCount,
    required int repeaterCount,
    required int hiddenCount,
    required int pinCount,
    required int guessedCount,
  }) {
    final brightness = Theme.of(context).brightness;
    return Container(
      margin: const EdgeInsets.only(top: 6),
      width: 230,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: MapPalette.panelOn(brightness),
        borderRadius: BorderRadius.circular(MeshRadii.md),
        border: Border.all(color: MapPalette.borderOn(brightness)),
        boxShadow: const [
          BoxShadow(
            color: MapPalette.markerShadow,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _statRow(context.l10n.map_visible, visibleCount, MapPalette.selected),
          _statRow(context.l10n.map_online, onlineCount, MapPalette.online),
          _statRow(
            context.l10n.map_repeaters,
            repeaterCount,
            MapPalette.repeater,
          ),
          _statRow(context.l10n.map_hidden, hiddenCount, MapPalette.offline),
          _statRow(context.l10n.map_markers, pinCount, MapPalette.shared),
          if (_mcoF0 case final source?) _statRow(source.e, _mcoF4.length, source.f),
          Divider(height: 16, color: MapPalette.borderOn(brightness)),
          _buildLegendItem(
            Icons.person,
            context.l10n.map_chat,
            MapPalette.selected,
          ),
          _buildLegendItem(
            Icons.router,
            context.l10n.map_repeater,
            MapPalette.repeater,
          ),
          _buildLegendItem(
            Icons.meeting_room,
            context.l10n.map_room,
            MapPalette.router,
          ),
          _buildLegendItem(
            Icons.sensors,
            context.l10n.map_sensor,
            MapPalette.sensor,
          ),
          _buildLegendItem(
            Icons.flag,
            context.l10n.map_pinDm,
            MapPalette.shared,
          ),
          if (guessedCount > 0)
            _buildLegendItem(
              Icons.not_listed_location,
              context.l10n.map_guessedLocation,
              MapPalette.textMuted,
            ),
          if (_mcoF0 case final source?) _buildLegendItem(null, source.e, source.f, image: source.g(15)),
        ],
      ),
    );
  }

  Widget _statRow(String label, int value, Color color) {
    final brightness = Theme.of(context).brightness;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                color: MapPalette.textSecondaryOn(brightness),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '$value',
            style: MeshTheme.mono(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: MapPalette.textPrimaryOn(brightness),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedNodeCard(
    BuildContext context,
    Contact contact,
    MeshCoreConnector connector,
  ) {
    final color = _markerColor(contact);
    final age = _ageOf(contact);
    final brightness = Theme.of(context).brightness;
    final panelTextPrimary = MapPalette.textPrimaryOn(brightness);
    final panelTextSecondary = MapPalette.textSecondaryOn(brightness);
    final pos = contact.hasLocation
        ? LatLng(contact.latitude!, contact.longitude!)
        : _selectedGuessPos;
    return Positioned(
      left: 12,
      right: 12,
      bottom: 12,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 1, end: 0),
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        builder: (context, t, child) => Transform.translate(
          offset: Offset(0, 32 * t),
          child: Opacity(opacity: 1 - t, child: child),
        ),
        child: MeshCard(
          margin: EdgeInsets.zero,
          padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
          color: MapPalette.panelOn(brightness),
          borderColor: MapPalette.borderOn(brightness),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AvatarCircle(
                    name: contact.name,
                    size: 38,
                    color: color,
                    icon: _getNodeIcon(contact.type),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                contact.name,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: panelTextPrimary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (contact.isFavorite) ...[
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.star,
                                size: 14,
                                color: MapPalette.stale,
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            StatusChip(
                              label: _ageLabel(age),
                              color: _ageColor(age),
                              fontSize: 9.5,
                              pulse: age == _NodeAge.online,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                contact.typeLabel(context.l10n),
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: panelTextSecondary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (pos != null)
                    IconButton(
                      color: panelTextPrimary,
                      icon: const Icon(Icons.center_focus_strong, size: 20),
                      tooltip: context.l10n.map_centerOnNode,
                      onPressed: () => _mapController.move(pos, max(_zoom, 15)),
                    ),
                  IconButton(
                    color: panelTextPrimary,
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: _clearSelection,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 14,
                runSpacing: 4,
                children: [
                  _miniMeta(
                    context.l10n.map_lastSeen,
                    _formatLastSeen(contact.lastHeard),
                  ),
                  _miniMeta(
                    context.l10n.map_path,
                    contact.pathLabel(
                      context.l10n,
                      pathHashByteWidth: connector.pathHashByteWidth,
                    ),
                  ),
                  _miniMeta('ID', contact.publicKeyHex.substring(0, 12)),
                  if (pos != null)
                    _miniMeta(
                      context.l10n.map_location,
                      '${contact.hasLocation ? '' : '~'}${pos.latitude.toStringAsFixed(5)}, ${pos.longitude.toStringAsFixed(5)}',
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._selectedNodeActions(context, contact, connector),
                  ContactLocationRequestButton(
                    contact: contact,
                    isConnected: connector.isConnected && connector.selfPublicKeyHex.isNotEmpty,
                    busy: _locationRequest != null,
                    locating: _locatingKey == contact.publicKeyHex,
                    onPressed: () => _requestNodeLocation(contact, connector),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: MapPalette.selected,
                    ),
                    onPressed: () => _showNodeInfo(
                      context,
                      contact,
                      guessedPosition: contact.hasLocation
                          ? null
                          : _selectedGuessPos,
                    ),
                    child: Text(context.l10n.map_details),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _requestNodeLocation(
    Contact contact,
    MeshCoreConnector connector,
  ) async {
    if (_locationRequest != null) return;
    final request = TelemetryLocationRequest();
    setState(() {
      _locationRequest = request;
      _locatingKey = contact.publicKeyHex;
    });
    var result = TelemetryLocationResult.failed;
    try {
      result = await request.run(connector, contact);
    } catch (_) {
      result = TelemetryLocationResult.failed;
    } finally {
      if (mounted && identical(_locationRequest, request)) {
        setState(() {
          _locationRequest = null;
          _locatingKey = null;
        });
      }
    }
    if (!mounted || !_isCurrentRouteActive || result == TelemetryLocationResult.cancelled) return;
    final l10n = context.l10n;
    final message = switch (result) {
      TelemetryLocationResult.located => l10n.map_locationUpdated,
      TelemetryLocationResult.noLocation => l10n.map_locationNotShared(contact.name),
      TelemetryLocationResult.failed => l10n.map_locationRequestFailed(contact.name),
      TelemetryLocationResult.cancelled => '',
    };
    _showMapSnackBar(content: Text(message));
    final updated = connector.getContactByPubKeyHex(contact.publicKeyHex);
    // Do not move the camera if the user selected another node meanwhile.
    if (result == TelemetryLocationResult.located &&
        _selectedKey == contact.publicKeyHex && updated != null && updated.hasLocation) {
      _mapController.move(LatLng(updated.latitude!, updated.longitude!), _zoom);
    }
  }

  Widget _miniMeta(String label, String value) {
    final brightness = Theme.of(context).brightness;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: MeshTheme.accentLabel(
            color: MapPalette.textMutedOn(brightness),
            fontSize: 8,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          value,
          style: MeshTheme.mono(
            fontSize: 11.5,
            color: MapPalette.textPrimaryOn(brightness),
          ),
        ),
      ],
    );
  }

  List<Widget> _selectedNodeActions(
    BuildContext context,
    Contact contact,
    MeshCoreConnector connector,
  ) {
    Widget action(String label, IconData icon, VoidCallback onPressed) {
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: FilledButton.icon(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            visualDensity: VisualDensity.compact,
          ),
          onPressed: onPressed,
          icon: Icon(icon, size: 16),
          label: Text(label, style: const TextStyle(fontSize: 12.5)),
        ),
      );
    }

    switch (contact.type) {
      case advTypeChat:
        return [
          action(context.l10n.contacts_openChat, Icons.chat_bubble_outline, () {
            unawaited(
              runWithContactOnNode(context, connector, contact, (stored) {
                final unread = connector.getUnreadCountForContactKey(
                  stored.publicKeyHex,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ChatScreen(contact: stored, initialUnreadCount: unread),
                  ),
                );
              }),
            );
          }),
        ];
      case advTypeRepeater:
        final wardrive = context.read<WardriveService>();
        final coverageVisible = _isWardriveRepeaterCoverageVisible(contact);
        return [
          action(context.l10n.map_manageRepeater, Icons.cell_tower, () {
            if (_blockMapActionIfOffline(connector)) return;
            _showRepeaterActions(context, contact, connector);
          }),
          action(
            coverageVisible
                ? context.l10n.map_wardriveHideRepeaterCoverage
                : context.l10n.map_wardriveShowRepeaterCoverage,
            coverageVisible
                ? Icons.layers_clear_outlined
                : Icons.layers_outlined,
            () => _toggleWardriveRepeaterCoverage(contact, wardrive),
          ),
        ];
      case advTypeRoom:
        return [
          action(context.l10n.map_joinRoom, Icons.meeting_room, () {
            if (_blockMapActionIfOffline(connector)) return;
            unawaited(
              runWithContactOnNode(
                context,
                connector,
                contact,
                (stored) => _showRoomLogin(context, stored),
              ),
            );
          }),
        ];
      default:
        return const [];
    }
  }

  List<_SharedMarker> _collectSharedMarkers(
    MeshCoreConnector connector,
    int markerSignature,
  ) {
    final locale = Localizations.localeOf(context);
    if (_sharedMarkersCacheSignature == markerSignature &&
        _sharedMarkersCacheLocale == locale) {
      return _cachedSharedMarkers;
    }

    // Build a _SharedMarker per message (history empty), grouped by dedupe key.
    // Afterwards pick the latest per key and fill its history from older ones.
    final updatesByKey = <String, List<_SharedMarker>>{};
    final selfName = connector.selfName ?? 'Me';

    void addUpdate(_SharedMarker update) {
      (updatesByKey[update.id] ??= <_SharedMarker>[]).add(update);
    }

    final deletionsByContact = <String, SharedMarkerDeletions>{};
    for (final contact in connector.contacts) {
      final messages = connector.getLoadedMessagesWithShared(contact);
      final deletions = deletionsByContact[contact.publicKeyHex] =
          SharedMarkerDeletions();
      for (final message in messages) {
        if (deletions.absorb(
          message.text,
          message.timestamp,
          pending:
              message.isOutgoing && message.status != MessageStatus.delivered,
        )) {
          continue;
        }
        final payload = parseMarkerText(message.text);
        if (payload == null) continue;
        final fromName = message.isOutgoing ? selfName : contact.name;
        final key = buildSharedMarkerKey(
          sourceId: contact.publicKeyHex,
          label: payload.label,
          fromName: fromName,
          flags: payload.flags,
          isChannel: false,
        );
        addUpdate(
          _SharedMarker(
            id: key,
            position: payload.position,
            label: payload.label.isEmpty
                ? context.l10n.map_sharedPin
                : payload.label,
            flags: payload.flags,
            fromName: fromName,
            sourceLabel: contact.name,
            timestamp: message.timestamp,
            isChannel: false,
            isPublicChannel: false,
            contactKeyHex: contact.publicKeyHex,
            sourceText: message.text.trim(),
            // A direct message and a room post are both acknowledged by the
            // far side, so the receipt is the confirmation. A send that gave
            // up is not in progress any more, so it stops spinning and gets
            // struck through instead.
            pendingDelivery:
                message.isOutgoing &&
                message.status != MessageStatus.delivered &&
                message.status != MessageStatus.failed,
            failedDelivery:
                message.isOutgoing && message.status == MessageStatus.failed,
            signature: _MarkerSignature(
              status: message.mcmpSignatureStatus,
              isOutgoing: message.isOutgoing,
              isSigned: message.mcmpIsSigned,
              wasMcmpV3: message.containerTimestamp != null,
              showFingerprint: false,
              verifiedSenderKeyHex: message.verifiedSenderKeyHex,
              nameCollision: message.mcmpNameCollision,
            ),
          ),
        );
      }
    }

    final deletionsByChannel = <int, SharedMarkerDeletions>{};
    for (final channel in connector.channels.where((c) => !c.isEmpty)) {
      final isPublic = _isPublicChannel(channel);
      final messages = connector.getLoadedChannelMessagesWithShared(channel);
      final deletions = deletionsByChannel[channel.index] =
          SharedMarkerDeletions();
      for (final message in messages) {
        // Blocked: no pin, and its `del:` command hides nobody else's. Both
        // halves of the answer are asked here rather than on the finished pin
        // list, because by then `absorb` has already recorded the command.
        if (message.isLegacyBlocked ||
            BlockedSenders.instance.hidesStoredMessage(
              message,
              connector.channelDisplayName(channel.index),
            )) {
          continue;
        }
        if (deletions.absorb(
          message.text,
          message.timestamp,
          pending: message.isOutgoing && message.repeatCount == 0,
        )) {
          continue;
        }
        final payload = parseMarkerText(message.text);
        if (payload == null) continue;
        final key = buildSharedMarkerKey(
          sourceId: 'channel:${channel.index}',
          label: payload.label,
          fromName: message.senderName,
          flags: payload.flags,
          isChannel: true,
        );
        addUpdate(
          _SharedMarker(
            id: key,
            position: payload.position,
            label: payload.label.isEmpty
                ? context.l10n.map_sharedPin
                : payload.label,
            flags: payload.flags,
            fromName: message.senderName,
            sourceLabel: channel.name.isEmpty
                ? context.l10n.channels_channelIndex(channel.index)
                : channel.name,
            timestamp: message.timestamp,
            isChannel: true,
            isPublicChannel: isPublic,
            channelName: channel.name,
            channelIndex: channel.index,
            sourceText: message.text.trim(),
            // Nobody acknowledges a broadcast, so hearing it repeated is the
            // only confirmation a channel post ever gets. See the contact
            // loop for `failed`.
            pendingDelivery:
                message.isOutgoing &&
                message.repeatCount == 0 &&
                message.status != ChannelMessageStatus.failed,
            failedDelivery:
                message.isOutgoing &&
                message.repeatCount == 0 &&
                message.status == ChannelMessageStatus.failed,
            signature: _MarkerSignature(
              status: message.mcmpSignatureStatus,
              isOutgoing: message.isOutgoing,
              isSigned: message.mcmpIsSigned,
              wasMcmpV3: message.containerTimestamp != null,
              showFingerprint: true,
              verifiedSenderKeyHex: message.verifiedSenderKeyHex,
              nameCollision: message.mcmpNameCollision,
            ),
          ),
        );
      }
    }

    final markers = <_SharedMarker>[];
    updatesByKey.forEach((_, updates) {
      updates.sort((a, b) => a.timestamp.compareTo(b.timestamp));
      final latest = updates.last;
      // History: older positions, drop consecutive duplicates at same position.
      final history = <LatLng>[];
      for (var i = 0; i < updates.length - 1; i++) {
        final p = updates[i].position;
        if (history.isEmpty ||
            history.last.latitude != p.latitude ||
            history.last.longitude != p.longitude) {
          history.add(p);
        }
      }
      final channelIndex = latest.channelIndex;
      final contactKeyHex = latest.contactKeyHex;
      final deletions = channelIndex != null
          ? deletionsByChannel[channelIndex]
          : (contactKeyHex == null ? null : deletionsByContact[contactKeyHex]);
      if (deletions?.hides(latest.sourceText, latest.timestamp) ?? false) {
        return;
      }
      markers.add(
        latest.copyWithHistory(
          history,
          pendingRemoval:
              deletions?.pendingHides(latest.sourceText, latest.timestamp) ??
              false,
        ),
      );
    });

    markers.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    _sharedMarkersCacheSignature = markerSignature;
    _sharedMarkersCacheLocale = locale;
    _cachedSharedMarkers = List.unmodifiable(markers);
    return _cachedSharedMarkers;
  }

  Color _sharedMarkerColor(_SharedMarker marker) {
    final style = marker.channelName == null
        ? null
        : _channelMarkerStyles.styleFor(marker.channelName);
    return style?.color ??
        (marker.isChannel
            ? (marker.isPublicChannel ? MapPalette.cluster : MapPalette.router)
            : MapPalette.shared);
  }

  Marker _buildSelfMarker(LatLng position) {
    return Marker(
      point: position,
      width: 40,
      height: 40,
      child: IgnorePointer(
        ignoring: true,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: MapPalette.panelDark,
            border: Border.all(color: MapPalette.markerOutline, width: 2.5),
            boxShadow: const [
              BoxShadow(
                color: MapPalette.markerShadow,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Builder(
            builder: (context) => ThemedIcon(
              ThemeIconSlot.mapSelf,
              color: MeshMapTheme.of(context).accent,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }

  /// Shared pins plus the "You" marker. With node clustering on (and
  /// neither overlaps nor a path trace shown), pins falling into the same
  /// ~64px grid cell at the current zoom, the grid the node clusters use,
  /// collapse into one numbered marker. The self position joins its cell,
  /// so pins placed at or near the user's position are not hidden under the
  /// "You" marker.
  List<Marker> _buildPoiAndSelfMarkers(
    List<_SharedMarker> pois, {
    required LatLng? selfPosition,
    required bool clusterPois,
  }) {
    if (!clusterPois) {
      return [
        ...pois.map(_buildSharedMarker),
        if (selfPosition != null) _buildSelfMarker(selfPosition),
      ];
    }
    final cellDeg = mapGridCellDegrees(_zoom);
    final cells = mapGridCluster(pois, (m) => m.position, cellDeg);
    final selfCellKey = selfPosition == null
        ? null
        : mapGridCellKey(selfPosition, cellDeg);
    final markers = <Marker>[];
    Marker? selfMarker;
    cells.forEach((key, members) {
      if (key == selfCellKey) {
        selfMarker = _poiClusterMarker(members, selfPosition: selfPosition);
      } else if (members.length == 1) {
        markers.add(_buildSharedMarker(members.first));
      } else {
        markers.add(_poiClusterMarker(members));
      }
    });
    // Self is drawn last so it stays on top of nearby node markers.
    if (selfPosition != null) {
      markers.add(selfMarker ?? _buildSelfMarker(selfPosition));
    }
    return markers;
  }

  Marker _poiClusterMarker(
    List<_SharedMarker> members, {
    LatLng? selfPosition,
  }) {
    final count = members.length;
    LatLng point;
    if (selfPosition != null) {
      point = selfPosition;
    } else {
      double lat = 0, lon = 0;
      for (final m in members) {
        lat += m.position.latitude;
        lon += m.position.longitude;
      }
      point = LatLng(lat / count, lon / count);
    }
    final l10n = context.l10n;
    return Marker(
      key: ValueKey('poi-cluster:${members.first.id}:$count'),
      point: point,
      width: 48,
      height: 48,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _showPoiClusterSheet(members, selfPosition: selfPosition),
        child: Center(
          child: PoiClusterMarker(
            count: count,
            includesSelf: selfPosition != null,
            semanticLabel: selfPosition != null
                ? l10n.map_youWithMarkers(count)
                : l10n.map_poiClusterSemantics(count),
          ),
        ),
      ),
    );
  }

  void _showPoiClusterSheet(
    List<_SharedMarker> members, {
    LatLng? selfPosition,
  }) {
    HapticFeedback.selectionClick();
    showMeshSheet<void>(
      context,
      builder: (sheetContext) {
        final l10n = sheetContext.l10n;
        final scheme = Theme.of(sheetContext).colorScheme;
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.7,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BottomSheetHeader(
                  title: selfPosition != null
                      ? l10n.map_youWithMarkers(members.length)
                      : l10n.map_poiClusterTitle(members.length),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      if (selfPosition != null)
                        ListTile(
                          leading: const Icon(
                            Icons.person_pin_circle,
                            color: MapPalette.selected,
                          ),
                          title: Text(l10n.pathTrace_you),
                          subtitle: Text(
                            '${selfPosition.latitude.toStringAsFixed(5)}, '
                            '${selfPosition.longitude.toStringAsFixed(5)}',
                            style: MeshTheme.mono(
                              fontSize: 13,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          onTap: () {
                            Navigator.pop(sheetContext);
                            _mapController.move(selfPosition, max(_zoom, 16));
                          },
                        ),
                      for (final marker in members)
                        ListTile(
                          leading: Icon(
                            Icons.flag,
                            color: _sharedMarkerColor(marker),
                          ),
                          title: Text(
                            marker.label.isEmpty
                                ? l10n.map_sharedPin
                                : marker.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            '${marker.fromName} · '
                            '${_formatLastSeen(marker.timestamp)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: MeshTheme.mono(
                              fontSize: 13,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          onTap: () {
                            Navigator.pop(sheetContext);
                            _showMarkerInfo(marker);
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Marker _buildSharedMarker(_SharedMarker marker) {
    final style = marker.channelName == null
        ? null
        : _channelMarkerStyles.styleFor(marker.channelName);
    final markerColor = _sharedMarkerColor(marker);
    final markerIcon = style?.icon ?? Icons.flag;
    return Marker(
      key: ValueKey('shared:${marker.id}'),
      point: marker.position,
      width: 60,
      height: 60,
      child: GestureDetector(
        onTap: () async {
          if (_removedMarkerIds.containsKey(marker.id)) {
            setState(() {
              _removedMarkerIds.remove(marker.id);
            });
            await _markerService.saveRemovedIds(_removedMarkerIds);
          }
          _showMarkerInfo(marker);
        },
        // A "remove for everyone" of ours that the mesh has not confirmed:
        // the pin fades instead of vanishing, since nothing has reached
        // anyone yet and the removal may still fail.
        child: Opacity(
          opacity: marker.pendingRemoval ? 0.4 : 1,
          // The circle stays the only thing that takes up space, so nothing on
          // the map moves. The waiting ring is a `Positioned` reaching outside
          // it with `Clip.none`: flutter_map puts each marker in a `Positioned`
          // inside one viewport-wide `Stack`, which clips at the viewport
          // rather than per marker, so painting past the marker's own box is
          // safe. Growing the marker itself is not.
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: markerColor,
                      border: Border.all(
                        color: MapPalette.markerOutline,
                        width: 2.5,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: MapPalette.markerShadow,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Icon(markerIcon, color: Colors.white, size: 19),
                  ),
                  // Both overlays are `Positioned`, which never contributes
                  // to the `Stack`'s size, so the circle stays the only thing
                  // that decides the marker's footprint.
                  if (marker.failedDelivery)
                    // Negative insets rather than `Positioned.fill`: filling
                    // would hand the bar the circle's own 36px as a maximum
                    // and a sized `Container` has to obey that, so the strike
                    // came out exactly as wide as the pin. The box is the
                    // length the bar needs; `Clip.none` above lets it overhang.
                    Positioned(
                      left: -7,
                      top: -7,
                      right: -7,
                      bottom: -7,
                      child: Center(
                        child: Transform.rotate(
                          angle: -pi / 4,
                          child: Container(
                            width: 50,
                            height: 3,
                            decoration: BoxDecoration(
                              // The same red the pin's destructive actions
                              // use, so a struck-through marker and the
                              // buttons that strike it read as one thing.
                              color: Theme.of(context).colorScheme.error,
                              borderRadius: BorderRadius.circular(2),
                              boxShadow: const [
                                BoxShadow(
                                  color: MapPalette.markerShadow,
                                  blurRadius: 3,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (marker.pendingDelivery)
                    Positioned(
                      left: -6,
                      top: -6,
                      right: -6,
                      bottom: -6,
                      child: IgnorePointer(
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: markerColor,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRepeaterActions(
    BuildContext context,
    Contact repeater,
    MeshCoreConnector connector,
  ) {
    final wardrive = context.read<WardriveService>();
    showRepeaterOptionsSheet(
      context: context,
      repeater: repeater,
      onPing: () {
        final hashByteWidth = connector.pathHashByteWidth;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PathTraceMapScreen(
              title: context.l10n.contacts_repeaterPing,
              path: Uint8List(0),
              flipPathAround: true,
              targetContact: repeater,
              pathHashByteWidth: hashByteWidth,
              useLiveTargetPath: false,
            ),
          ),
        );
      },
      onManage: () => unawaited(
        runWithContactOnNode(
          context,
          connector,
          repeater,
          (stored) => _showRepeaterLogin(context, stored),
        ),
      ),
      onRequestRegions: () => unawaited(
        runWithContactOnNode(
          context,
          connector,
          repeater,
          (stored) =>
              _openRepeaterRegionRequestTrace(context, connector, stored),
        ),
      ),
      onToggleFavorite: () => unawaited(
        runWithContactOnNode(
          context,
          connector,
          repeater,
          (stored) => unawaited(
            connector.setContactFlags(stored, isFavorite: !stored.isFavorite),
          ),
        ),
      ),
      extraTilesBuilder: (sheetContext) => context
          .read<SettingsSectionsService>()
          .contactActionTiles(
            sheetContext,
            navigatorContext: context,
            contactName: repeater.name,
            contactType: repeater.type,
            contactKeyHex: repeater.publicKeyHex,
            spreadingFactor: connector.currentSf,
            loadRecords: ({isCancelled}) =>
                ContactActionDataHelper.loadChannelRecords(
                  connector,
                  includeSharedHistory: context
                      .read<AppSettingsService>()
                      .settings
                      .sharedMessageHistoryMode
                      .includesChannels,
                  isCancelled: isCancelled,
                ),
            loadNodes: () => ContactActionDataHelper.nodes(connector),
            openTrace: (pathBytes, hashByteWidth) =>
                _openServiceTrace(context, pathBytes, hashByteWidth),
            openEstimate: (estimate) =>
                _openServiceEstimate(context, estimate),
          ),
      ignoredInWardrive: wardrive.isRepeaterIgnored(repeater.publicKeyHex),
      onWardriveIgnoredChanged: (ignored) => unawaited(
        wardrive.setRepeaterIgnored(repeater.publicKeyHex, ignored),
      ),
      onShare: () => unawaited(
        runWithContactOnNode(
          context,
          connector,
          repeater,
          (stored) => unawaited(_exportContactFromMap(connector, stored)),
        ),
      ),
      onShareZeroHop: () => unawaited(
        runWithContactOnNode(
          context,
          connector,
          repeater,
          (stored) => unawaited(_shareContactZeroHopFromMap(connector, stored)),
        ),
      ),
      onDelete: () => _confirmDeleteMapContact(context, connector, repeater),
    );
  }

  Uint8List _contactPathPrefix(Contact contact, int hashByteWidth) {
    if (contact.publicKey.isEmpty) return Uint8List(0);
    final width = hashByteWidth
        .clamp(1, pubKeySize)
        .toInt()
        .clamp(1, contact.publicKey.length)
        .toInt();
    return Uint8List.fromList(contact.publicKey.sublist(0, width));
  }

  void _openRepeaterRegionRequestTrace(
    BuildContext context,
    MeshCoreConnector connector,
    Contact repeater,
  ) {
    final hashByteWidth = connector.pathHashByteWidth;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MapScreen(
          initialTracePath: _contactPathPrefix(repeater, hashByteWidth),
          initialTraceHashByteWidth: hashByteWidth,
          initializeInitialTraceViewport: true,
          regionRequestTarget: repeater,
        ),
      ),
    );
  }

  Future<void> _openServiceTrace(
    BuildContext context,
    List<int> pathBytes,
    int hashByteWidth,
  ) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => MapScreen(
          initialTracePath: Uint8List.fromList(pathBytes),
          initialTraceHashByteWidth: hashByteWidth,
          initializeInitialTraceViewport: true,
        ),
      ),
    );
  }

  Future<void> _openServiceEstimate(
    BuildContext context,
    McoContactActionEstimate estimate,
  ) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => MapScreen(
          highlightPosition: LatLng(estimate.latitude, estimate.longitude),
          highlightLabel: estimate.label,
          highlightAsEstimate: true,
          neighborFocus: NeighborMapFocus.focusedRepeaters(
            repeaterKeys: [
              for (final key in estimate.anchorPublicKeys)
                pubKeyToHex(Uint8List.fromList(key)),
            ],
          ),
          highlightLinks: [
            for (var i = 0; i < estimate.anchorLatitudes.length; i++)
              LatLng(
                estimate.anchorLatitudes[i],
                estimate.anchorLongitudes[i],
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _exportContactFromMap(
    MeshCoreConnector connector,
    Contact contact,
  ) async {
    final response = Completer<Uint8List>();
    late final StreamSubscription<Uint8List> subscription;
    subscription = connector.receivedFrames.listen((frame) {
      if (frame.isEmpty || frame.first != respCodeExportContact) return;
      if (!response.isCompleted) {
        response.complete(Uint8List.fromList(frame.sublist(1)));
      }
    });

    try {
      await connector.sendFrame(
        buildExportContactFrame(contact.publicKey),
        waitForGenericAck: true,
      );
      final packet = await response.future.timeout(const Duration(seconds: 5));
      if (packet.length < 98) {
        throw const FormatException('Invalid exported contact packet');
      }
      await Clipboard.setData(
        ClipboardData(text: 'meshcore://${pubKeyToHex(packet)}'),
      );
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(context.l10n.contacts_contactAdvertCopied),
      );
    } catch (_) {
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(context.l10n.contacts_contactAdvertCopyFailed),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    } finally {
      await subscription.cancel();
    }
  }

  Future<void> _shareContactZeroHopFromMap(
    MeshCoreConnector connector,
    Contact contact,
  ) async {
    try {
      await connector.sendFrame(
        buildZeroHopContact(contact.publicKey),
        waitForGenericAck: true,
      );
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(context.l10n.contacts_zeroHopContactAdvertSent),
      );
    } catch (_) {
      if (!mounted) return;
      _showMapSnackBar(
        content: Text(context.l10n.contacts_zeroHopContactAdvertFailed),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  void _confirmDeleteMapContact(
    BuildContext context,
    MeshCoreConnector connector,
    Contact contact,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.contacts_deleteContact),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.contacts_removeConfirm(contact.name)),
            if (connector.autoAddsContactType(contact.type)) ...[
              const SizedBox(height: 12),
              Text(
                context.l10n.contacts_removeAutoAddNote,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              unawaited(deleteContactWithFeedback(context, connector, contact));
            },
            child: Text(
              context.l10n.common_delete,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  void _showRepeaterLogin(BuildContext context, Contact repeater) {
    showDialog(
      context: context,
      builder: (context) => RepeaterLoginDialog(
        repeater: repeater,
        onLogin: (password, isAdmin) {
          // Navigate to repeater hub screen after successful login
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RepeaterHubScreen(
                repeater: repeater,
                password: password,
                isAdmin: isAdmin,
              ),
            ),
          );
        },
      ),
    );
  }

  void _showRoomLogin(BuildContext context, Contact room) {
    showRoomLoginDialog(context, room);
  }

  void _showNodeInfo(
    BuildContext context,
    Contact contact, {
    LatLng? guessedPosition,
  }) {
    final connector = context.read<MeshCoreConnector>();
    final wardrive = context.read<WardriveService>();
    showMeshSheet(
      context,
      builder: (sheetContext) {
        final actions = <Widget>[];
        if (contact.type == advTypeChat) {
          actions.add(
            FilledButton(
              onPressed: () {
                Navigator.pop(sheetContext);
                unawaited(
                  runWithContactOnNode(context, connector, contact, (stored) {
                    final unread = connector.getUnreadCountForContactKey(
                      stored.publicKeyHex,
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(
                          contact: stored,
                          initialUnreadCount: unread,
                        ),
                      ),
                    );
                  }),
                );
              },
              child: Text(context.l10n.contacts_openChat),
            ),
          );
        }
        if (contact.type == advTypeRepeater) {
          final coverageVisible = _isWardriveRepeaterCoverageVisible(contact);
          actions.add(
            FilledButton(
              onPressed: () {
                if (_blockMapActionIfOffline(connector)) return;
                Navigator.pop(sheetContext);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;
                  _showRepeaterActions(context, contact, connector);
                });
              },
              child: Text(context.l10n.map_manageRepeater),
            ),
          );
          actions.add(
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.pop(sheetContext);
                  _toggleWardriveRepeaterCoverage(contact, wardrive);
                },
                icon: Icon(
                  coverageVisible
                      ? Icons.layers_clear_outlined
                      : Icons.layers_outlined,
                  size: 16,
                ),
                label: Text(
                  coverageVisible
                      ? context.l10n.map_wardriveHideRepeaterCoverage
                      : context.l10n.map_wardriveShowRepeaterCoverage,
                ),
              ),
            ),
          );
        }
        if (contact.type == advTypeRoom) {
          actions.add(
            FilledButton(
              onPressed: () {
                if (_blockMapActionIfOffline(connector)) return;
                Navigator.pop(sheetContext);
                unawaited(
                  runWithContactOnNode(
                    context,
                    connector,
                    contact,
                    (stored) => _showRoomLogin(context, stored),
                  ),
                );
              },
              child: Text(context.l10n.map_joinRoom),
            ),
          );
        }
        return NodeInfoSheet(
          contact: contact,
          pathHashByteWidth: connector.pathHashByteWidth,
          guessedPosition: guessedPosition,
          icon: _getNodeIcon(contact.type),
          color: _getNodeColor(contact.type),
          lastSeenText: _formatLastSeen(contact.lastHeard),
          actions: actions,
        );
      },
    );
  }

  void _handleQuickSwitch(int index, BuildContext context) {
    if (index == 2) return;
    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          buildQuickSwitchRoute(const ContactsScreen(hideBackButton: true)),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          buildQuickSwitchRoute(const ChannelsScreen(hideBackButton: true)),
        );
        break;
    }
  }

  Future<void> _disconnect(BuildContext context, MeshCoreConnector connector) async {
    await showDisconnectDialog(context, connector);
  }

  Future<void> _clearDiscoveredContactsCache(
    BuildContext context,
    MeshCoreConnector connector,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.map_clearDiscoveredContactsCache),
        content: Text(context.l10n.map_clearDiscoveredContactsCacheDisclaimer),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(context.l10n.common_deleteAll),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      connector.removeAllDiscoveredContacts();
    }
  }

  /// Sends a "remove for everyone" command back into the marker's channel.
  /// Returns false when the channel is gone or the app is offline.
  Future<bool> _sendMarkerDeletion(
    MeshCoreConnector connector,
    _SharedMarker marker,
  ) async {
    if (connector.isOfflineMode) return false;
    final command = SharedMarkerDeletion.commandFor(marker.sourceText);
    final channelIndex = marker.channelIndex;
    if (channelIndex != null) {
      for (final channel in connector.channels) {
        if (channel.index != channelIndex || channel.isEmpty) continue;
        await connector.sendChannelMessage(channel, command);
        return true;
      }
      return false;
    }
    final contactKeyHex = marker.contactKeyHex;
    if (contactKeyHex == null) return false;
    for (final contact in connector.contacts) {
      if (contact.publicKeyHex != contactKeyHex) continue;
      await connector.sendMessage(contact, command);
      return true;
    }
    return false;
  }

  /// One action of the marker dialog: icon over a small caption.
  ///
  /// Four translated captions never fit one line beside their icons, so they
  /// sit under them at label size and share the width equally. No colour on
  /// the text style, so it follows the button's foreground.
  Widget _markerAction({
    required IconData icon,
    required String label,
    required Color? color,
    required VoidCallback onPressed,
  }) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: color,
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        onPressed: onPressed,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 11, height: 1.2),
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  /// Removes the pin as the dialog's button did, and offers to put it back:
  /// an invisible marker cannot be tapped to restore it, so the undo is the
  /// one chance short of the filter sheet.
  Future<void> _removeMarkerWithUndo(_SharedMarker marker) async {
    final previousRemoved = Map<String, DateTime>.from(_removedMarkerIds);
    final previousHiddenAt = _hiddenMarkerIds[marker.id];
    final at = DateTime.now();
    setState(() {
      _hiddenMarkerIds[marker.id] = at;
      _removedMarkerIds = {...previousRemoved, marker.id: at};
    });
    await _markerService.saveRemovedIds(_removedMarkerIds);
    if (!mounted) return;
    _showMapSnackBar(
      content: Text(context.l10n.map_markerRemoved),
      actionLabel: context.l10n.common_undo,
      onAction: () async {
        if (!mounted) return;
        setState(() {
          if (previousHiddenAt == null) {
            _hiddenMarkerIds.remove(marker.id);
          } else {
            _hiddenMarkerIds[marker.id] = previousHiddenAt;
          }
          _removedMarkerIds = previousRemoved;
        });
        await _markerService.saveRemovedIds(_removedMarkerIds);
      },
    );
  }

  /// Brings back every pin removed on this phone (the filter sheet's entry).
  Future<void> _restoreRemovedMarkers() async {
    final count = _removedMarkerIds.length;
    if (count == 0) return;
    setState(() {
      for (final id in _removedMarkerIds.keys) {
        _hiddenMarkerIds.remove(id);
      }
      _removedMarkerIds = <String, DateTime>{};
    });
    await _markerService.saveRemovedIds(_removedMarkerIds);
    if (!mounted) return;
    _showMapSnackBar(content: Text(context.l10n.map_markersRestored(count)));
  }

  /// Keep the map's overlay feedback above its floating controls.
  Future<void> _confirmAndSetMyLocation(
    MeshCoreConnector connector,
    LatLng position,
  ) async {
    await confirmAndSetMyLocation(
      context,
      connector,
      position,
      onResult: (ok) => _showMapSnackBar(
        content: Text(
          ok
              ? context.l10n.map_locationSetSuccess
              : context.l10n.map_locationSetFailed,
        ),
        backgroundColor: ok ? null : Theme.of(context).colorScheme.error,
      ),
    );
  }

  void _showMarkerInfo(_SharedMarker marker) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          marker.label.isEmpty ? context.l10n.map_sharedPin : marker.label,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow(
              context.l10n.map_from,
              marker.fromName,
              // The same badge the chat bubble shows, for the message this pin
              // was parsed from: a signed placement or removal is the only
              // thing tying it to an author rather than to a display name.
              trailing: marker.signature?.isVisible == true
                  ? McmpSignatureBadge(
                      status: marker.signature!.status,
                      isOutgoing: marker.signature!.isOutgoing,
                      isSigned: marker.signature!.isSigned,
                      wasMcmpV3: marker.signature!.wasMcmpV3,
                      verifiedSenderKeyHex:
                          marker.signature!.verifiedSenderKeyHex,
                      nameCollision: marker.signature!.nameCollision,
                      showFingerprint: marker.signature!.showFingerprint,
                      textScale: 1,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      errorColor: Theme.of(context).colorScheme.error,
                    )
                  : null,
            ),
            _buildInfoRow(context.l10n.map_source, marker.sourceLabel),
            _buildInfoRow(
              context.l10n.map_sharedAt,
              _formatLastSeen(marker.timestamp),
            ),
            _buildInfoRow(
              context.l10n.map_location,
              '${marker.position.latitude.toStringAsFixed(6)}, ${marker.position.longitude.toStringAsFixed(6)}',
            ),
            if (marker.flags.isNotEmpty)
              _buildInfoRow(context.l10n.map_flags, marker.flags),
            const SizedBox(height: 12),
            Text(
              context.l10n.map_markerHideHint,
              style: TextStyle(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              context.l10n.map_markerRemoveHint,
              style: TextStyle(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        // One Row instead of the default OverflowBar, which stacks four
        // entries into a column of full-width buttons.
        actionsPadding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
        actions: [
          Row(
            // Top-aligned, so the icons line up across the row even when one
            // caption wraps to a second line and its neighbours do not.
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _markerAction(
                icon: Icons.visibility_off_outlined,
                label: context.l10n.common_hide,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                onPressed: () {
                  setState(() {
                    _hiddenMarkerIds[marker.id] = DateTime.now();
                  });
                  Navigator.pop(dialogContext);
                },
              ),
              // Same crossed-out eye as hiding, filled and red: removing is
              // the same gesture made permanent.
              _markerAction(
                icon: Icons.visibility_off,
                label: context.l10n.common_remove,
                color: Theme.of(context).colorScheme.error,
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  await _removeMarkerWithUndo(marker);
                },
              ),
              if (marker.sourceText.isNotEmpty &&
                  (marker.channelIndex != null ||
                      marker.contactKeyHex != null))
                _markerAction(
                  icon: Symbols.group_off,
                  label: context.l10n.map_removeMarkerForEveryone,
                  color: Theme.of(context).colorScheme.error,
                  onPressed: () async {
                    // Closed before the send, not after: the command goes
                    // through the normal outbound queue and can sit there,
                    // and leaving the dialog up meanwhile reads as a hang.
                    final connector = context.read<MeshCoreConnector>();
                    Navigator.pop(dialogContext);
                    final sent = await _sendMarkerDeletion(connector, marker);
                    if (!sent && mounted) {
                      _showMapSnackBar(
                        content: Text(context.l10n.app_offline_unableToMessage),
                      );
                    }
                  },
                ),
              _markerAction(
                icon: Icons.close,
                label: context.l10n.common_close,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                onPressed: () => Navigator.pop(dialogContext),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {Widget? trailing}) {
    final valueText = SelectableText(
      value,
      style: MeshTheme.mono(
        fontSize: 13,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          if (trailing == null)
            valueText
          else
            Row(
              mainAxisSize: MainAxisSize.min,
              // Centred on the value, not bottom-aligned: the badge is much
              // shorter than a text line, and sharing a baseline drops it
              // into the descender space below the name.
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(child: valueText),
                const SizedBox(width: 6),
                trailing,
              ],
            ),
        ],
      ),
    );
  }

  String _formatLastSeen(DateTime lastSeen) {
    final now = DateTime.now();
    final difference = now.difference(lastSeen);

    if (difference.inSeconds < 60) {
      return context.l10n.time_justNow;
    } else if (difference.inMinutes < 60) {
      return context.l10n.time_minutesAgo(difference.inMinutes);
    } else if (difference.inHours < 24) {
      return context.l10n.time_hoursAgo(difference.inHours);
    } else {
      return context.l10n.time_daysAgo(difference.inDays);
    }
  }

  void _showShareMarkerAtPositionSheet({
    required BuildContext context,
    required MeshCoreConnector connector,
    required LatLng position,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.75,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.content_copy),
                  title: Text(context.l10n.map_copyCoordsFromMap),
                  onTap: () async {
                    final copiedMsg = context.l10n.map_coordsCopied;
                    Navigator.pop(sheetContext);
                    await Clipboard.setData(
                      ClipboardData(text: _formatCoordinates(position)),
                    );
                    if (!mounted) return;
                    _showMapSnackBar(content: Text(copiedMsg));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.place),
                  title: Text(context.l10n.map_shareMarkerHere),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _shareMarker(
                      context: context,
                      connector: connector,
                      position: position,
                      defaultLabel: context.l10n.map_pointOfInterest,
                      flags: 'poi',
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.my_location),
                  title: Text(context.l10n.map_setAsMyLocation),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    unawaited(_confirmAndSetMyLocation(connector, position));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.close),
                  title: Text(context.l10n.common_cancel),
                  onTap: () => Navigator.pop(sheetContext),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _shareMarker({
    required BuildContext context,
    required MeshCoreConnector connector,
    required LatLng position,
    required String defaultLabel,
    required String flags,
  }) async {
    if (_blockMapActionIfOffline(connector)) return;
    if (!connector.isConnected) {
      _showMapSnackBar(
        content: Text(context.l10n.map_connectToShareMarkers),
      );
      return;
    }

    final label = await showDialog<String>(
      context: context,
      builder: (_) => MarkerLabelDialog(
        maxBytes: _maxMarkerLabelBytes(position, flags),
        defaultLabel: defaultLabel,
        confirmText: context.l10n.common_continue,
      ),
    );
    if (label == null || !mounted) return;

    final markerText = _formatMarkerMessage(position, label, flags);
    if (!mounted) return;

    await _showRecipientSheet(
      // ignore: use_build_context_synchronously
      context: context,
      connector: connector,
      markerText: markerText,
    );
  }

  /// Bytes left for the label.
  ///
  /// Starts from the channel budget for this node — which already accounts for
  /// `"<name>: "` — then applies the user's outgoing cap, which counts that
  /// same prefix and so has it subtracted. What remains loses the marker
  /// scaffold and the `del:` prefix, so the author can later send this exact
  /// marker text back as a "remove for everyone" command without overflowing.
  int _maxMarkerLabelBytes(LatLng position, String flags) {
    final connector = context.read<MeshCoreConnector>();
    // The channel is picked after the label, so the budget is the tightest
    // of the channels it may go to: each sends under a name of its own.
    final channels = connector.channels.where((c) => !c.isEmpty).toList();
    var limit = channels.isEmpty
        ? maxChannelMessageBytes(connector.selfName)
        : channels
              .map((c) => connector.maxChannelTextBytes(c.index))
              .reduce(min);
    final outgoingLimit = context
        .read<AppSettingsService>()
        .settings
        .channelMaxbytesOutgoing;
    if (outgoingLimit > 0) {
      final prefixBytes = channels.isEmpty
          ? channelSenderPrefixBytes(connector.selfName)
          : channels
                .map(
                  (c) => channelSenderPrefixBytes(
                    connector.channelSendName(c.index),
                  ),
                )
                .reduce(max);
      limit = min(limit, max(0, outgoingLimit - prefixBytes));
    }
    final scaffold = utf8.encode(_formatMarkerMessage(position, '', flags));
    final reserved = scaffold.length + SharedMarkerDeletion.prefix.length;
    return max(0, limit - reserved);
  }

  /// The plain `lat,lon` form, which is both what a marker message carries and
  /// what a coordinate message pasted into a chat is parsed back from.
  String _formatCoordinates(LatLng position) {
    return '${position.latitude.toStringAsFixed(6)},'
        '${position.longitude.toStringAsFixed(6)}';
  }

  String _formatMarkerMessage(LatLng position, String label, String flags) =>
      formatMarkerText(position.latitude, position.longitude, label, flags);

  Future<void> _showRecipientSheet({
    required BuildContext context,
    required MeshCoreConnector connector,
    required String markerText,
  }) async {
    if (!connector.isLoadingChannels && connector.channels.isEmpty) {
      connector.getChannels();
    }
    String query = '';

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          return Consumer<MeshCoreConnector>(
            builder: (consumerContext, liveConnector, child) {
              final allContacts = liveConnector.contacts
                  .where(
                    (contact) =>
                        contact.type != advTypeRepeater &&
                        contact.type != advTypeRoom,
                  )
                  .toList();
              // The search box heads the whole sheet, so it narrows the
              // channels below the contacts as well. Matched against the label
              // the row actually shows, so an unnamed channel is findable by
              // the "Channel N" it is displayed as.
              final allChannels = liveConnector.channels
                  .where((c) => !c.isEmpty)
                  .toList();
              final matchingChannels = query.isEmpty
                  ? allChannels
                  : allChannels
                        .where(
                          (c) => ChannelMarkerStyles.displayName(
                            c,
                          ).toLowerCase().contains(query),
                        )
                        .toList();
              return SafeArea(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.75,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                          child: Text(
                            context.l10n.map_sendToContact,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText:
                                  context.l10n.contacts_searchContactsNoNumber,
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                            onChanged: (value) {
                              setSheetState(() {
                                query = value.toLowerCase();
                              });
                            },
                          ),
                        ),
                        ...allContacts
                            .where(
                              (contact) =>
                                  query.isEmpty ||
                                  matchesContactQuery(contact, query),
                            )
                            .map((contact) {
                              return ListTile(
                                leading: const Icon(Icons.person),
                                title: Text(contact.name),
                                onTap: () {
                                  Navigator.pop(sheetContext);
                                  liveConnector.sendMessage(
                                    contact,
                                    markerText,
                                  );
                                },
                              );
                            }),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                          child: Text(
                            context.l10n.map_sendToChannel,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (liveConnector.isLoadingChannels)
                          const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: LinearProgressIndicator(),
                          )
                        // Tied to the unfiltered list: this says the node
                        // has no channels, not that the query missed. A query
                        // that matches nothing shows nothing, as on the
                        // contacts above.
                        else if (allChannels.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: Text(context.l10n.map_noChannelsAvailable),
                          )
                        else
                          ...matchingChannels.map((channel) {
                            final isPublic = _isPublicChannel(channel);
                            final label = ChannelMarkerStyles.displayName(
                              channel,
                            );
                            return ListTile(
                              leading: Icon(
                                isPublic ? Icons.public : Icons.tag,
                                color: isPublic
                                    ? MapPalette.cluster
                                    : MapPalette.repeater,
                              ),
                              title: Text(label),
                              onTap: () async {
                                Navigator.pop(sheetContext);
                                final canSend = isPublic
                                    ? await _confirmPublicShare(context, label)
                                    : true;
                                if (canSend) {
                                  liveConnector.sendChannelMessage(
                                    channel,
                                    markerText,
                                  );
                                }
                              },
                            );
                          }),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  bool _isPublicChannel(Channel channel) {
    return channel.isPublicChannel;
  }

  Future<bool> _confirmPublicShare(
    BuildContext context,
    String channelLabel,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.map_publicLocationShare),
        content: Text(
          context.l10n.map_publicLocationShareConfirm(channelLabel),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(context.l10n.common_share),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void _showFilterDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    _showFilterSheet(context, settingsService);
  }

  void _showFilterSheet(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final showOnlineFilters =
        networkMapAvailable &&
        _showsOnline(context.read<UiViewStateService>().mapSource);
    showMeshSheet(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          return Consumer<AppSettingsService>(
            builder: (consumerContext, service, child) {
              final settings = service.settings;
              final scheme = Theme.of(sheetContext).colorScheme;

              Widget freshnessChip(_Freshness value, String label) {
                final selected = _freshness == value;
                final accent = switch (value) {
                  _Freshness.all => MapPalette.selected,
                  _Freshness.online => MapPalette.online,
                  _Freshness.recent => MapPalette.stale,
                  _Freshness.stale => MapPalette.offline,
                };
                return FilterChip(
                  label: Text(label),
                  selected: selected,
                  showCheckmark: true,
                  checkmarkColor: accent,
                  backgroundColor: scheme.surfaceContainerLow,
                  selectedColor: Color.alphaBlend(
                    accent.withValues(alpha: 0.22),
                    scheme.surfaceContainerHigh,
                  ),
                  side: BorderSide(
                    color: selected ? accent : scheme.outline,
                    width: selected ? 1.5 : 1,
                  ),
                  labelStyle: TextStyle(
                    color: selected
                        ? scheme.onSurface
                        : scheme.onSurfaceVariant,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  ),
                  onSelected: (_) {
                    setSheetState(() {});
                    setState(() => _freshness = value);
                  },
                );
              }

              return SafeArea(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.8,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BottomSheetHeader(
                          title: sheetContext.l10n.map_filterNodes,
                        ),
                        SectionHeader(sheetContext.l10n.map_activity),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              freshnessChip(
                                _Freshness.all,
                                sheetContext.l10n.time_allTime,
                              ),
                              freshnessChip(
                                _Freshness.online,
                                sheetContext.l10n.map_online,
                              ),
                              freshnessChip(
                                _Freshness.recent,
                                sheetContext.l10n.map_recent,
                              ),
                              freshnessChip(
                                _Freshness.stale,
                                sheetContext.l10n.map_stale,
                              ),
                            ],
                          ),
                        ),
                        SectionHeader(
                          sheetContext.l10n.map_lastSeenTime,
                          trailing: Text(
                            _getTimeFilterLabel(settings.mapTimeFilterHours),
                            style: MeshTheme.mono(
                              fontSize: 11,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Slider(
                            value: _hoursToSliderValue(
                              settings.mapTimeFilterHours,
                            ),
                            min: 0,
                            max: 100,
                            divisions: 100,
                            onChanged: (value) {
                              final hours = _sliderValueToHours(value);
                              service.setMapTimeFilterHours(hours);
                            },
                          ),
                        ),
                        SectionHeader(sheetContext.l10n.map_nodeTypes),
                        SwitchListTile(
                          title: Text(sheetContext.l10n.map_chatNodes),
                          value: settings.mapShowChatNodes,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapShowChatNodes(value),
                        ),
                        SwitchListTile(
                          title: Text(sheetContext.l10n.map_repeaters),
                          value: settings.mapShowRepeaters,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapShowRepeaters(value),
                        ),
                        SwitchListTile(
                          title: Text(sheetContext.l10n.map_otherNodes),
                          value: settings.mapShowOtherNodes,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapShowOtherNodes(value),
                        ),
                        if (_mcoF0 case final source?) ListenableBuilder(listenable: source,
                          builder: (context, _) => SwitchListTile(title: Text(source.e), value: source.c,
                            dense: true, onChanged: source.d)),
                        if (showOnlineFilters)
                          SwitchListTile(
                            title: Text(sheetContext.l10n.map_showOnlineLinks),
                            value: settings.mapShowOnlineLinks,
                            dense: true,
                            onChanged: service.setMapShowOnlineLinks,
                          ),
                        SectionHeader(sheetContext.l10n.map_markers),
                        SwitchListTile(
                          title: Text(sheetContext.l10n.map_showSharedMarkers),
                          value: settings.mapShowMarkers,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapShowMarkers(value),
                        ),
                        ListTile(
                          leading: const Icon(Icons.restore),
                          title: Text(
                            sheetContext.l10n.map_restoreRemovedMarkers,
                          ),
                          subtitle: Text(
                            sheetContext.l10n.map_restoreRemovedMarkersSubtitle(
                              _removedMarkerIds.length,
                            ),
                          ),
                          dense: true,
                          enabled: _removedMarkerIds.isNotEmpty,
                          onTap: () async {
                            await _restoreRemovedMarkers();
                            setSheetState(() {});
                          },
                        ),
                        SwitchListTile(
                          title: Text(sheetContext.l10n.map_clusterNodes),
                          subtitle: Text(
                            sheetContext.l10n.map_clusterNodesSubtitle,
                          ),
                          value: settings.mapClusterNodes,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapClusterNodes(value),
                        ),
                        SwitchListTile(
                          title: Text(
                            sheetContext.l10n.map_showGuessedLocations,
                          ),
                          value: settings.mapShowGuessedLocations,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapShowGuessedLocations(value),
                        ),
                        SwitchListTile(
                          title: Text(
                            sheetContext.l10n.map_showDiscoveryContacts,
                          ),
                          value: settings.mapShowDiscoveryContacts,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapShowDiscoveryContacts(value),
                        ),
                        SwitchListTile(
                          title: Text(sheetContext.l10n.map_showOverlaps),
                          value: settings.mapShowOverlaps,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapShowOverlaps(value),
                        ),
                        SectionHeader(sheetContext.l10n.map_keyPrefix),
                        SwitchListTile(
                          title: Text(sheetContext.l10n.map_filterByKeyPrefix),
                          value: settings.mapKeyPrefixEnabled,
                          dense: true,
                          onChanged: (value) =>
                              service.setMapKeyPrefixEnabled(value),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          child: TextFormField(
                            initialValue: settings.mapKeyPrefix,
                            enabled: settings.mapKeyPrefixEnabled,
                            decoration: InputDecoration(
                              labelText: sheetContext.l10n.map_publicKeyPrefix,
                              hintText:
                                  sheetContext.l10n.map_publicKeyPrefixHint,
                              isDense: true,
                            ),
                            style: MeshTheme.mono(fontSize: 13),
                            onChanged: (value) =>
                                service.setMapKeyPrefix(value),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Convert hours to slider value (0-100) with exponential scaling
  double _hoursToSliderValue(double hours) {
    if (hours == 0) return 100; // All time

    // Map hours exponentially
    // 0-24h: 0-40
    // 24h-7d: 40-60
    // 7d-30d: 60-80
    // 30d-6mo: 80-99
    // All time: 100

    if (hours <= 24) {
      return (hours / 24) * 40;
    } else if (hours <= 168) {
      // 7 days
      return 40 + ((hours - 24) / (168 - 24)) * 20;
    } else if (hours <= 720) {
      // 30 days
      return 60 + ((hours - 168) / (720 - 168)) * 20;
    } else if (hours <= 4380) {
      // 6 months
      return 80 + ((hours - 720) / (4380 - 720)) * 19;
    } else {
      return 100;
    }
  }

  // Convert slider value (0-100) to hours with exponential scaling
  double _sliderValueToHours(double value) {
    if (value >= 99.5) return 0; // All time

    if (value <= 40) {
      return (value / 40) * 24; // 0-24 hours
    } else if (value <= 60) {
      return 24 + ((value - 40) / 20) * (168 - 24); // 1-7 days
    } else if (value <= 80) {
      return 168 + ((value - 60) / 20) * (720 - 168); // 7-30 days
    } else {
      return 720 + ((value - 80) / 19) * (4380 - 720); // 30 days - 6 months
    }
  }

  String _getTimeFilterLabel(double hours) {
    if (hours == 0) return context.l10n.time_allTime;

    if (hours < 1) {
      return '${(hours * 60).round()} ${context.l10n.time_minutes}';
    } else if (hours < 24) {
      final h = hours.round();
      return '$h ${h == 1 ? context.l10n.time_hour : context.l10n.time_hours}';
    } else if (hours < 168) {
      final days = (hours / 24).round();
      return '$days ${days == 1 ? context.l10n.time_day : context.l10n.time_days}';
    } else if (hours < 720) {
      final weeks = (hours / 168).round();
      return '$weeks ${weeks == 1 ? context.l10n.time_week : context.l10n.time_weeks}';
    } else if (hours < 4380) {
      final months = (hours / 730).round();
      return '$months ${months == 1 ? context.l10n.time_month : context.l10n.time_months}';
    } else {
      return context.l10n.time_allTime;
    }
  }

  bool get _isRegionRequestTrace => _regionRequestTarget != null;

  Uint8List _pathPrefixForContact(
    MeshCoreConnector connector,
    Contact contact,
  ) {
    if (contact.publicKey.isEmpty) return Uint8List(0);
    final width = _activePathHashWidth(connector)
        .clamp(1, contact.publicKey.length)
        .toInt();
    return Uint8List.fromList(contact.publicKey.sublist(0, width));
  }

  Uint8List _targetPathPrefix(MeshCoreConnector connector) {
    final target = _regionRequestTarget;
    return target == null
        ? Uint8List(0)
        : _pathPrefixForContact(connector, target);
  }

  bool _pathEndsWithContact(
    MeshCoreConnector connector,
    Contact contact,
  ) {
    final targetPrefix = _pathPrefixForContact(connector, contact);
    if (targetPrefix.isEmpty || _pathTrace.length < targetPrefix.length) {
      return false;
    }
    final start = _pathTrace.length - targetPrefix.length;
    for (var index = 0; index < targetPrefix.length; index++) {
      if (_pathTrace[start + index] != targetPrefix[index]) return false;
    }
    return true;
  }

  bool _pathEndsWithRegionRequestTarget(MeshCoreConnector connector) {
    final target = _regionRequestTarget;
    return target != null && _pathEndsWithContact(connector, target);
  }

  void _addToPath(BuildContext context, Contact contact, {LatLng? position}) {
    // Commit any pending manual edit first so a tapped hop is appended to the
    // typed path rather than overwritten when the field later loses focus.
    if (_pathEditFocus.hasFocus) _pathEditFocus.unfocus();
    final connector = context.read<MeshCoreConnector>();
    final activeWidth = _activePathHashWidth(connector);
    final hopWidth = min(
      activeWidth,
      contact.publicKey.length,
    ).toInt();
    final hopPrefix = contact.publicKey.sublist(0, hopWidth);
    final currentTail = _lastPathTraceHopPrefix(connector);
    if (currentTail != null && listEquals(currentTail, hopPrefix)) {
      return;
    }
    final keepTargetLast =
        _isRegionRequestTrace && _pathEndsWithRegionRequestTarget(connector);
    final targetPrefix = keepTargetLast ? _targetPathPrefix(connector) : null;
    final targetWidth = targetPrefix?.length ?? 0;
    setState(() {
      if (keepTargetLast && targetWidth > 0) {
        _pathTrace.removeRange(
          _pathTrace.length - targetWidth,
          _pathTrace.length,
        );
        if (_pathTraceHopWidths.isNotEmpty) {
          _pathTraceHopWidths.removeLast();
        }
      }
      _pathTrace.addAll(hopPrefix); // Add the hop-width pubkey prefix.
      _pathTraceHopWidths.add(hopWidth);
      if (position != null) {
        _pathTracePositionOverrides[PathHelper.formatHopHex(hopPrefix)] =
            position;
      }
      if (targetPrefix != null && targetPrefix.isNotEmpty) {
        _pathTrace.addAll(targetPrefix);
        _pathTraceHopWidths.add(targetWidth);
      }
      _rebuildPathTraceAuxiliary();
      _syncPathEditText();
    });
  }

  List<int>? _lastPathTraceHopPrefix(MeshCoreConnector connector) {
    if (_pathTrace.isEmpty) return null;
    final recordedBytes = _pathTraceHopWidths.fold<int>(
      0,
      (total, width) => total + width,
    );
    final width = _pathTraceHopWidths.isNotEmpty &&
            recordedBytes == _pathTrace.length
        ? _pathTraceHopWidths.last
        : _activePathHashWidth(connector);
    if (width <= 0 || width > _pathTrace.length) return null;
    return _pathTrace.sublist(_pathTrace.length - width);
  }

  void _startPath(LatLng position) {
    final connector = context.read<MeshCoreConnector>();
    _resetTraceForChangedRadio(connector);
    setState(() {
      _isBuildingPathTrace = true;
      _pathTracePanelCollapsed = false;
      _regionRequestTarget = null;
      _pathTraceHashWidth ??= connector.pathHashByteWidth;
      _pathTraceStart = position;
      _rebuildPathTraceAuxiliary();
      _syncPathEditText();
    });
  }

  void _savePathTraceDraft() {
    final connector = context.read<MeshCoreConnector>();
    final draft = _traceDraft;
    final key = connector.selfPublicKey;
    if (key == null && draft.radioKey != null) return;
    final width = _activePathHashWidth(connector);
    if (!listEquals(draft.radioKey, key) ||
        !listEquals(draft.pathBytes, _pathTrace) ||
        draft.hashByteWidth != width || draft.returnPath != _traceReturnPath) {
      draft.invalidateResult();
    }
    draft.radioKey = key == null ? null : Uint8List.fromList(key);
    draft.active = _isBuildingPathTrace;
    draft.returnPath = _traceReturnPath;
    draft.hashByteWidth = width;
    draft.start = _pathTraceStart;
    draft.pathBytes
      ..clear()
      ..addAll(_pathTrace);
    draft.hopWidths
      ..clear()
      ..addAll(_pathTraceHopWidths);
    draft.contacts
      ..clear()
      ..addAll(_pathTraceContacts);
    draft.points
      ..clear()
      ..addAll(_points);
    draft.positionOverrides
      ..clear()
      ..addAll(_pathTracePositionOverrides);
    draft.editorText = _pathEditController.text;
  }

  void _restorePathTraceDraft() {
    if (_traceDraftRestored) return;
    final connector = context.read<MeshCoreConnector>();
    final draft = _traceDraft;
    if (widget.routePickerMode || (widget.initialTracePath?.isNotEmpty ?? false)) {
      _traceDraftRestored = true;
      return;
    }
    // A reconnect can temporarily clear SELF_INFO. Keep the previous radio's
    // draft until an actual identity is available; never restore it unbound.
    if (connector.selfPublicKey == null && draft.hasHops) return;
    _traceDraftRestored = true;
    if (!draft.belongsTo(connector.selfPublicKey)) {
      draft.clear();
      draft.active = false;
      return;
    }
    if (!draft.hasHops && (draft.editorText?.isEmpty ?? true) && !draft.active) {
      return;
    }
    final editorText = draft.editorText;
    _traceReturnPath = draft.returnPath;
    _isBuildingPathTrace = draft.active;
    _pathTraceHashWidth = draft.hashByteWidth;
    _pathTraceStart = MapLocationHelper.nodeLocation(connector);
    _pathTrace.addAll(draft.pathBytes);
    _pathTraceHopWidths.addAll(draft.hopWidths);
    _pathTracePositionOverrides.addAll(draft.positionOverrides);
    _rebuildPathTraceAuxiliary();
    _syncPathEditText();
    if (editorText != null) {
      _pathEditController.text = editorText;
      draft.editorText = editorText;
    }
  }

  void _resetTraceForChangedRadio(MeshCoreConnector connector) {
    if (!_traceDraftRestored ||
        connector.selfPublicKey == null ||
        _traceDraft.radioKey == null ||
        _traceDraft.belongsTo(connector.selfPublicKey)) {
      return;
    }
    // Before deriving the map body: no notifications, IO or radio commands.
    _traceDraft.clear();
    _traceDraft.active = false;
    final key = connector.selfPublicKey;
    _traceDraft.radioKey = key == null ? null : Uint8List.fromList(key);
    _isBuildingPathTrace = false;
    _regionRequestTarget = null;
    _pathTrace.clear();
    _pathTraceHopWidths.clear();
    _pathTraceContacts.clear();
    _pathTracePositionOverrides.clear();
    _pathTraceSegmentEstimated.clear();
    _points.clear();
    _polylines.clear();
    _pathTraceHashWidth = null;
    _pathEditController.clear();
  }

  void _closePathTrace() {
    _commitPathEdit();
    _pathEditFocus.unfocus();
    if (widget.routePickerMode) {
      Navigator.of(context).pop(Uint8List.fromList(_pathTrace));
      return;
    }
    setState(() {
      _isBuildingPathTrace = false;
      _savePathTraceDraft();
    });
  }

  void _clearPathTrace() {
    _pathEditFocus.unfocus();
    setState(() {
      _pathTrace.clear();
      _pathTraceHopWidths.clear();
      _pathTracePositionOverrides.clear();
      _rebuildPathTraceAuxiliary();
      _pathEditController.clear();
      _savePathTraceDraft();
    });
  }

  void _setTraceReturnPath(bool value) {
    _commitPathEdit();
    _pathEditFocus.unfocus();
    if (_traceReturnPath == value) return;
    setState(() {
      _traceReturnPath = value;
      _savePathTraceDraft();
    });
  }

  /// Mirrors the current [_pathTrace] into the editable hop field, unless the
  /// user is actively editing it.
  void _syncPathEditText() {
    if (_pathEditFocus.hasFocus) {
      _savePathTraceDraft();
      return;
    }
    final width = _activePathHashWidth(context.read<MeshCoreConnector>());
    final hopText = PathHelper.splitPathBytes(
      _pathTrace,
      width,
    ).map(PathHelper.formatHopHex).join(',');
    if (_pathEditController.text != hopText) {
      _pathEditController.text = hopText;
    }
    _savePathTraceDraft();
  }

  /// Commits a manual edit of the hop list (on focus loss). Uppercases, strips
  /// characters outside the "a-zA-Z0-9," alphabet (and spaces), collapses and
  /// trims commas, then keeps only hops whose length matches the node's path
  /// hash mode (width * 2 hex chars) and are valid hex.
  void _commitPathEdit() {
    if (!mounted || !_isBuildingPathTrace) return;
    final width = _activePathHashWidth(context.read<MeshCoreConnector>());
    final expectedLen = width * 2;

    var text = _pathEditController.text.toUpperCase();
    text = text.replaceAll(RegExp(r'[^A-Za-z0-9,]'), '');
    text = text.replaceAll(' ', '');
    text = text.replaceAll(RegExp(r',{2,}'), ',');
    text = text.replaceAll(RegExp(r'^,+|,+$'), '');

    final rawHops = text.isEmpty ? const <String>[] : text.split(',');
    final canonicalHops = <String>[];
    final bytes = <int>[];
    final widths = <int>[];
    for (final hop in rawHops) {
      if (hop.length != expectedLen) continue;
      final hopBytes = _hexStringToBytes(hop);
      if (hopBytes == null) continue;
      bytes.addAll(hopBytes);
      widths.add(width);
      canonicalHops.add(hop);
    }

    setState(() {
      _pathTrace
        ..clear()
        ..addAll(bytes);
      _pathTraceHopWidths
        ..clear()
        ..addAll(widths);
      _rebuildPathTraceAuxiliary();
      _pathEditController.text = canonicalHops.join(',');
      _savePathTraceDraft();
    });
  }

  List<int>? _hexStringToBytes(String hex) {
    if (hex.length % 2 != 0) return null;
    final out = <int>[];
    for (var i = 0; i < hex.length; i += 2) {
      final b = int.tryParse(hex.substring(i, i + 2), radix: 16);
      if (b == null) return null;
      out.add(b);
    }
    return out;
  }

  /// Rebuilds [_pathTraceContacts] and [_points] from the current [_pathTrace]
  /// by resolving each hop to a known repeater/room contact (by pubkey prefix).
  /// Manually-entered hops without a matching located contact simply contribute
  /// no map point.
  void _rebuildPathTraceAuxiliary() {
    final connector = context.read<MeshCoreConnector>();
    final width = _activePathHashWidth(connector);
    _pathTraceContacts.clear();
    _points.clear();
    _pathTraceSegmentEstimated.clear();
    _polylines.clear();
    if (_pathTraceStart != null) _points.add(_pathTraceStart!);
    var skippedUnlocatedHop = false;
    final activeHopKeys = <String>{};
    for (final hop in PathHelper.splitPathBytes(_pathTrace, width)) {
      final hopKey = PathHelper.formatHopHex(hop);
      activeHopKeys.add(hopKey);
      final contact = _contactForHopPrefix(connector, hop);
      final overridePosition = _pathTracePositionOverrides[hopKey];
      if (contact != null) {
        _pathTraceContacts.add(
          overridePosition == null
              ? contact
              : contact.copyWith(
                  latitude: overridePosition.latitude,
                  longitude: overridePosition.longitude,
                ),
        );
      }
      final position = overridePosition ??
          (contact?.hasLocation ?? false
              ? LatLng(contact!.latitude!, contact.longitude!)
              : null);
      if (position == null) {
        skippedUnlocatedHop = true;
        continue;
      }
      if (_points.isNotEmpty) {
        _pathTraceSegmentEstimated.add(skippedUnlocatedHop);
      }
      _points.add(position);
      skippedUnlocatedHop = false;
    }
    _pathTracePositionOverrides.removeWhere(
      (hopKey, _) => !activeHopKeys.contains(hopKey),
    );
  }

  List<Polyline> _buildPathTracePolylines() {
    final lines = <Polyline>[];
    var index = 0;
    while (index < _pathTraceSegmentEstimated.length) {
      final estimated = _pathTraceSegmentEstimated[index];
      var end = index + 1;
      while (end < _pathTraceSegmentEstimated.length &&
          _pathTraceSegmentEstimated[end] == estimated) {
        end++;
      }
      lines.add(
        Polyline(
          points: _points.sublist(index, end + 1),
          strokeWidth: 4,
          color: MapPalette.selected,
          pattern: estimated
              ? StrokePattern.dashed(segments: const [10, 7])
              : const StrokePattern.solid(),
        ),
      );
      index = end;
    }
    return lines;
  }

  Future<void> _initializeInitialTrace(
    MeshCoreConnector connector,
    Uint8List initialTrace,
  ) async {
    final width = (widget.initialTraceHashByteWidth ??
            connector.pathHashByteWidth)
        .clamp(1, pubKeySize)
        .toInt();
    setState(() {
      _traceDraft.clear();
      final key = connector.selfPublicKey;
      _traceDraft.radioKey = key == null ? null : Uint8List.fromList(key);
      _pathTraceHashWidth = width;
      _traceReturnPath = _traceDraft.returnPath;
      _pathTracePositionOverrides.clear();
      _isBuildingPathTrace = true;
      _pathTrace
        ..clear()
        ..addAll(initialTrace);
      _pathTraceHopWidths
        ..clear()
        ..addAll(
          List<int>.filled((initialTrace.length / width).ceil(), width),
        );
      _rebuildPathTraceAuxiliary();
      _syncPathEditText();
    });

    if (!widget.initializeInitialTraceViewport) {
      return;
    }
    final resolvedStart = await _preferredMapLocationFuture!;
    if (!mounted) return;
    final start = resolvedStart ?? MapLocationHelper.nodeLocation(connector);
    setState(() {
      _pathTraceStart = start;
      _initialTraceViewportReady = true;
      _rebuildPathTraceAuxiliary();
    });
    _fitInitialTraceViewport();
  }

  Future<void> _applyPreferredMapLocation() async {
    final location = await _preferredMapLocationFuture!;
    if (!mounted) return;
    setState(() {
      _preferredMapLocation = location;
      _mapLocationResolutionReady = true;
      if (_isBuildingPathTrace && widget.initialTracePath == null) {
        _pathTraceStart = location ?? MapLocationHelper.nodeLocation(
          context.read<MeshCoreConnector>(),
        );
        _rebuildPathTraceAuxiliary();
        _savePathTraceDraft();
      }
    });
  }

  void _fitInitialTraceViewport() {
    if (!widget.initializeInitialTraceViewport ||
        !_initialTraceViewportReady ||
        _initialTraceViewportFitted ||
        !_hasInitializedMap ||
        _points.isEmpty) {
      return;
    }
    _initialTraceViewportFitted = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_points.length == 1) {
        _mapController.move(_points.first, 15);
        return;
      }

      final latitudes = _points.map((point) => point.latitude).toList();
      final longitudes = _points.map((point) => point.longitude).toList();
      final minLatitude = latitudes.reduce(min);
      final maxLatitude = latitudes.reduce(max);
      final minLongitude = longitudes.reduce(min);
      final maxLongitude = longitudes.reduce(max);
      if (minLatitude == maxLatitude && minLongitude == maxLongitude) {
        _mapController.move(_points.first, 15);
        return;
      }
      _mapController.fitCamera(
        CameraFit.bounds(
          bounds: LatLngBounds(
            LatLng(minLatitude, minLongitude),
            LatLng(maxLatitude, maxLongitude),
          ),
          padding: EdgeInsets.fromLTRB(
            48,
            _initialTraceTopPadding(),
            96,
            160,
          ),
          maxZoom: 16,
        ),
      );
    });
  }

  double _initialTraceTopPadding() {
    const panelTop = 16.0;
    const clearanceBelowPanel = 42.0;
    const fallbackPanelHeight = 220.0;
    final renderObject = _pathTracePanelKey.currentContext
        ?.findRenderObject();
    final panelHeight = renderObject is RenderBox && renderObject.hasSize
        ? renderObject.size.height
        : fallbackPanelHeight;
    return panelTop + panelHeight + clearanceBelowPanel;
  }

  Contact? _contactForHopPrefix(MeshCoreConnector connector, List<int> prefix) {
    for (final c in connector.contacts) {
      if (c.type != advTypeRepeater && c.type != advTypeRoom) continue;
      if (c.publicKey.length < prefix.length) continue;
      if (listEquals(c.publicKey.sublist(0, prefix.length), prefix)) {
        return c;
      }
    }
    return null;
  }

  int _activePathHashWidth(MeshCoreConnector connector) {
    if (_pathTraceHopWidths.isNotEmpty) {
      final first = _pathTraceHopWidths.first.clamp(1, pubKeySize).toInt();
      if (_pathTraceHopWidths.every((width) => width == first)) return first;
    }
    return (_pathTraceHashWidth ?? connector.pathHashByteWidth)
        .clamp(1, pubKeySize).toInt();
  }

  void _removePath() {
    setState(() {
      if (_pathTrace.isEmpty && _pathTraceHopWidths.isEmpty) return;
      final recordedHopWidth = _pathTraceHopWidths.isNotEmpty
          ? _pathTraceHopWidths.removeLast()
          : context.read<MeshCoreConnector>().pathHashByteWidth.clamp(
              1,
              pubKeySize,
            );
      final hopByteCount = min(recordedHopWidth, _pathTrace.length).toInt();
      // A path trace hop can be wider than one byte; remove the full hash
      // prefix. Auxiliary lists may be shorter after a manual edit (hops with
      // no resolved/located contact), so guard every pop.
      if (_pathTrace.isNotEmpty) {
        _pathTrace.removeRange(
          _pathTrace.length - hopByteCount,
          _pathTrace.length,
        );
      }
      _rebuildPathTraceAuxiliary();
      _syncPathEditText();
    });
  }

  // void _openManualPathTrace() {
  //   _commitPathEdit();
  //   _pathEditFocus.unfocus();
  //   final connector = context.read<MeshCoreConnector>();
  //   unawaited(ManualPathTraceScreen.open(
  //     context,
  //     initialText: _pathEditController.text,
  //     initialRoundTrip: _traceReturnPath,
  //     initialHashWidth: _activePathHashWidth(connector),
  //   ));
  // }

  void _openPathTraceResult({
    required bool flipPathAround,
    bool reuseLastResult = false,
  }) {
    _commitPathEdit();
    _pathEditFocus.unfocus();
    final connector = context.read<MeshCoreConnector>();
    final draft = _traceDraft;
    _savePathTraceDraft();
    final saved = reuseLastResult ? draft.lastResult : null;
    if (_pathTrace.isEmpty ||
        (reuseLastResult &&
            (saved == null || !draft.belongsTo(connector.selfPublicKey)))) {
      return;
    }
    if (!reuseLastResult) draft.invalidateResult();
    final hashW = _activePathHashWidth(connector);
    final path = Uint8List.fromList(_pathTrace);
    final key = connector.selfPublicKey;
    final radio = key == null ? null : Uint8List.fromList(key);
    final revision = draft.revision;
    final contacts = List<Contact>.of(
      reuseLastResult ? draft.resultContacts : _pathTraceContacts,
      growable: false,
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PathTraceMapScreen(
          title: reuseLastResult
              ? '${context.l10n.contacts_pathTrace} / ${context.l10n.map_pathTraceViewLast}'
              : context.l10n.contacts_pathTrace,
          path: path,
          flipPathAround: flipPathAround,
          pathHashByteWidth: hashW,
          pathContacts: contacts,
          revealMapManually: true,
          initialTraceFrame: saved?.frame,
          initialTraceObservations: saved?.observations ?? const [],
          onTraceResult: (result) {
            // A -> B -> A edits must still reject a late result from A.
            if (radio == null || draft.revision != revision ||
                !listEquals(radio, connector.selfPublicKey) ||
                !listEquals(draft.pathBytes, path) ||
                draft.hashByteWidth != hashW || draft.returnPath != flipPathAround) {
              return;
            }
            draft.lastResult = result;
            draft.resultContacts = List.unmodifiable(contacts);
            if (mounted) setState(() {});
          },
        ),
      ),
    );
  }

  Contact? _lastPathRepeater(MeshCoreConnector connector) {
    if (_pathTrace.isEmpty) return null;
    final recordedBytes = _pathTraceHopWidths.fold<int>(
      0,
      (total, width) => total + width,
    );
    final lastHopWidth =
        _pathTraceHopWidths.isNotEmpty && recordedBytes == _pathTrace.length
        ? _pathTraceHopWidths.last
        : _activePathHashWidth(connector);
    if (lastHopWidth <= 0 || lastHopWidth > _pathTrace.length) return null;
    final prefix = _pathTrace.sublist(_pathTrace.length - lastHopWidth);
    final contact = _contactForHopPrefix(connector, prefix);
    return contact?.type == advTypeRepeater ? contact : null;
  }

  void _openCurrentPathRegionRequest() {
    if (_pathEditFocus.hasFocus) _pathEditFocus.unfocus();
    _commitPathEdit();
    final connector = context.read<MeshCoreConnector>();
    final target = _lastPathRepeater(connector);
    if (target == null) {
      _showMapSnackBar(
        content: Text(context.l10n.map_regionRequestPathMustEndWithTarget),
      );
      return;
    }
    _openRegionRequestResult(targetOverride: target);
  }

  void _openRegionRequestResult({Contact? targetOverride}) {
    final connector = context.read<MeshCoreConnector>();
    final target = targetOverride ?? _regionRequestTarget;
    if (target == null) return;
    if (_pathEditFocus.hasFocus) _pathEditFocus.unfocus();
    _commitPathEdit();
    if (!_pathEndsWithContact(connector, target)) {
      _showMapSnackBar(
        content: Text(context.l10n.map_regionRequestPathMustEndWithTarget),
      );
      return;
    }

    final hashW = _activePathHashWidth(connector);
    final recordedBytes = _pathTraceHopWidths.fold<int>(
      0,
      (total, width) => total + width,
    );
    final hopCount =
        _pathTraceHopWidths.isNotEmpty && recordedBytes == _pathTrace.length
        ? _pathTraceHopWidths.length
        : PathHelper.splitPathBytes(_pathTrace, hashW).length;
    final requestHopCount = hopCount;
    final targetHopWidth = _pathTraceHopWidths.isNotEmpty
        ? _pathTraceHopWidths.last.clamp(1, _pathTrace.length).toInt()
        : hashW.clamp(1, _pathTrace.length).toInt();
    // The map route includes the target as its last visual hop. The firmware
    // already receives the target's full public key, so direct delivery and
    // the anonymous reply path must contain only intermediate hops.
    final requestPath = Uint8List.fromList(
      _pathTrace.sublist(0, _pathTrace.length - targetHopWidth),
    );
    final transportHopCount = requestHopCount > 0 ? requestHopCount - 1 : 0;

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => RegionManagementScreen(
          initialFetchRepeater: target,
          initialFetchPath: requestPath,
          initialFetchHopCount: transportHopCount,
          initialFetchPathHashByteWidth: hashW,
        ),
      ),
    );
  }

  Widget _buildPathTraceControls() {
    final hasHops = _pathTrace.isNotEmpty;
    return PathTraceControls(
      onClose: _closePathTrace,
      onRemove: hasHops ? _removePath : null,
      onClear: hasHops && !_isRegionRequestTrace ? _clearPathTrace : null,
      onRegions: hasHops && !_isRegionRequestTrace ? _openCurrentPathRegionRequest : null,
      onLastResult: hasHops && !_isRegionRequestTrace && _traceDraft.lastResult != null
          ? () => _openPathTraceResult(flipPathAround: _traceReturnPath, reuseLastResult: true)
          : null,
      onRun: !hasHops ? null : _isRegionRequestTrace
          ? () => _openRegionRequestResult()
          : () => _openPathTraceResult(flipPathAround: _traceReturnPath),
      regionRequest: _isRegionRequestTrace,
      roundTrip: _traceReturnPath,
      onRoundTrip: hasHops && !_isRegionRequestTrace
          ? () => _setTraceReturnPath(true) : null,
      onAsEntered: hasHops && !_isRegionRequestTrace
          ? () => _setTraceReturnPath(false) : null,
      // Mode hint remains hidden to keep the panel compact.
      // Text(_traceReturnPath ? l10n.map_pathTraceModeRoundTripHint
      //     : l10n.map_pathTraceModeAsEnteredHint),
    );
  }

  Widget _buildPathTraceOverlay() {
    final l10n = context.l10n;
    final brightness = Theme.of(context).brightness;
    final isImperial =
        context.read<AppSettingsService>().settings.unitSystem ==
        UnitSystem.imperial;
    return Positioned(
      top: 16,
      left: 16,
      right: 16,
      child: DecoratedBox(
        key: _pathTracePanelKey,
        decoration: BoxDecoration(
          color: MapPalette.panelOn(brightness),
          borderRadius: BorderRadius.circular(MeshRadii.md),
          border: Border.all(color: MapPalette.borderOn(brightness)),
          boxShadow: const [
            BoxShadow(
              color: MapPalette.markerShadow,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        l10n.contacts_pathTrace,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: _pathTracePanelCollapsed
                          ? l10n.pathMap_expandPanel
                          : l10n.pathMap_collapsePanel,
                      icon: Icon(
                        _pathTracePanelCollapsed
                            ? Icons.expand_less
                            : Icons.expand_more,
                      ),
                      onPressed: () {
                        if (_pathEditFocus.hasFocus) {
                          _commitPathEdit();
                          _pathEditFocus.unfocus();
                        }
                        setState(() {
                          _pathTracePanelCollapsed = !_pathTracePanelCollapsed;
                        });
                      },
                    ),
                  ],
                ),
                if (!_pathTracePanelCollapsed) ...[
                  const SizedBox(height: 6),
                  if (_pathTrace.isNotEmpty)
                    Text(
                      '${l10n.path_currentPathLabel} ${formatDistance(getPathDistanceMeters(_points), isImperial: isImperial)}',
                      style: MeshTheme.mono(
                        fontSize: 12,
                        color: MapPalette.textSecondaryOn(brightness),
                      ),
                    ),
                  TextField(
                    controller: _pathEditController,
                    focusNode: _pathEditFocus,
                    textAlign: TextAlign.center,
                    textCapitalization: TextCapitalization.characters,
                    autocorrect: false,
                    enableSuggestions: false,
                    minLines: 1,
                    maxLines: 3,
                    cursorColor: MapPalette.selected,
                    inputFormatters: [
                      TextInputFormatter.withFunction(
                        (oldValue, newValue) =>
                            newValue.copyWith(text: newValue.text.toUpperCase()),
                      ),
                    ],
                    // Tapping anywhere outside the field (e.g. the map) blurs it
                    // and commits the edit.
                    onTapOutside: (_) => _pathEditFocus.unfocus(),
                    onSubmitted: (_) => _pathEditFocus.unfocus(),
                    onChanged: (value) {
                      if (_traceDraft.editorText == value) return;
                      _traceDraft.editorText = value;
                      _traceDraft.invalidateResult();
                    },
                    decoration: InputDecoration(
                      isDense: true,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 4),
                      hintText: l10n.map_tapToAdd,
                      hintStyle: MeshTheme.mono(
                        fontSize: 13,
                        color: MapPalette.textMutedOn(brightness),
                      ),
                    ),
                    style: MeshTheme.mono(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: MapPalette.selected,
                    ),
                  ),
                  _buildPathTraceControls(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showMapSnackBar({
    required Widget content,
    Color? backgroundColor,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    _removeMapSnackBarOverlay();
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (overlayContext) {
        final theme = Theme.of(overlayContext);
        final scheme = theme.colorScheme;
        final bottomInset = MediaQuery.paddingOf(overlayContext).bottom;
        return Positioned(
          left: 20,
          right: 20,
          bottom: bottomInset + 72,
          child: Material(
            color: backgroundColor ?? scheme.surfaceContainerHigh,
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(MeshRadii.md),
            ),
            clipBehavior: Clip.hardEdge,
            child: InkWell(
              onTap: _removeMapSnackBarOverlay,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                child: DefaultTextStyle(
                  style:
                      theme.snackBarTheme.contentTextStyle ??
                      theme.textTheme.bodyMedium!.copyWith(
                        color: backgroundColor == null
                            ? scheme.onSurface
                            : scheme.onError,
                      ),
                  child: actionLabel == null || onAction == null
                      ? content
                      : Row(
                          children: [
                            Expanded(child: content),
                            const SizedBox(width: 12),
                            TextButton(
                              onPressed: () {
                                _removeMapSnackBarOverlay();
                                onAction();
                              },
                              child: Text(actionLabel),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );

    _mapSnackBarOverlay = entry;
    overlay.insert(entry);
    _mapSnackBarOverlayTimer = Timer(
      const Duration(seconds: 4),
      _removeMapSnackBarOverlay,
    );
  }

  bool _blockMapActionIfOffline(MeshCoreConnector connector) {
    if (!connector.isOfflineMode) return false;
    _showMapSnackBar(
      content: Text(context.l10n.app_offline_unableToMessage),
      backgroundColor: Theme.of(context).colorScheme.error,
    );
    return true;
  }

  void _removeMapSnackBarOverlay() {
    _mapSnackBarOverlayTimer?.cancel();
    _mapSnackBarOverlayTimer = null;
    final entry = _mapSnackBarOverlay;
    _mapSnackBarOverlay = null;
    if (entry != null && entry.mounted) entry.remove();
  }
}

enum _NodeAge { online, recent, stale }

enum _Freshness { all, online, recent, stale }

int _bytesSignature(Iterable<int>? bytes) {
  if (bytes == null) return 0;
  return Object.hashAll(bytes);
}

int _mapContactSignature(Contact contact) {
  return Object.hash(
    contact.publicKeyHex,
    contact.name,
    contact.type,
    contact.flags,
    contact.pathLength,
    _bytesSignature(contact.path),
    contact.pathHashWidth,
    contact.pathOverride,
    _bytesSignature(contact.pathOverrideBytes),
    contact.latitude,
    contact.longitude,
    contact.lastHeard.millisecondsSinceEpoch,
    contact.lastMessageAt.millisecondsSinceEpoch,
    contact.isActive,
  );
}

class _MapConnectorSnapshot {
  final MeshCoreConnector connector;
  final int contactsSignature;
  final int markerSignature;
  final int batterySignature;
  final int uiSignature;

  const _MapConnectorSnapshot({
    required this.connector,
    required this.contactsSignature,
    required this.markerSignature,
    required this.batterySignature,
    required this.uiSignature,
  });

  factory _MapConnectorSnapshot.fromConnector(
    MeshCoreConnector connector,
    List<Contact> allContacts,
  ) {
    final batterySignature = Object.hashAll(
      allContacts
          .where((contact) => contact.type == advTypeRepeater)
          .map(
            (contact) => Object.hash(
              contact.publicKeyHex,
              connector.getRepeaterBatteryMillivolts(contact.publicKeyHex),
            ),
          ),
    );

    // The pin list is cached against this signature, so a rule added or
    // lifted has to be visible to it: a redraw alone would serve the cache.
    final markerParts = <Object?>[
      connector.selfName,
      BlockedSenders.instance.revision,
    ];
    for (final contact in connector.contacts) {
      markerParts.add(contact.publicKeyHex);
      markerParts.add(contact.name);
      for (final message in connector.getLoadedMessagesWithShared(contact)) {
        // Arrived while its room author was muted: no pin, and its `del:`
        // erases nobody else's. Ahead of `absorb` for the same reason the
        // channel loop is.
        if (message.isLegacyBlocked) continue;
        final text = message.text.trimLeft();
        if (!text.startsWith('m:') &&
            !text.startsWith(SharedMarkerDeletion.prefix)) {
          continue;
        }
        markerParts.add(
          Object.hash(
            message.messageId,
            message.text,
            message.timestamp.millisecondsSinceEpoch,
            message.isOutgoing,
            // The delivery receipt is what stops the spinner, and it changes
            // nothing else about the message.
            message.status,
          ),
        );
      }
    }
    for (final channel in connector.channels) {
      markerParts.add(
        Object.hash(
          channel.index,
          channel.name,
          channel.isPublicChannel,
          channel.isEmpty,
        ),
      );
      for (final message in connector.getLoadedChannelMessagesWithShared(
        channel,
      )) {
        final text = message.text.trimLeft();
        if (!text.startsWith('m:') &&
            !text.startsWith(SharedMarkerDeletion.prefix)) {
          continue;
        }
        markerParts.add(
          Object.hash(
            message.messageId,
            message.text,
            message.senderName,
            message.timestamp.millisecondsSinceEpoch,
            // Blocking flags one already-received message without touching
            // anything else about it, and that has to reach the cache. So does
            // a manual signature re-check, which the info dialog repeats.
            message.isLegacyBlocked,
            message.mcmpSignatureStatus,
            // The first repeat is what stops the spinner, and it changes
            // nothing else about the message. Nor does giving up, which
            // strikes the pin through.
            message.repeatCount,
            message.status,
          ),
        );
      }
    }

    return _MapConnectorSnapshot(
      connector: connector,
      contactsSignature: Object.hashAll(allContacts.map(_mapContactSignature)),
      markerSignature: Object.hashAll(markerParts),
      batterySignature: batterySignature,
      uiSignature: Object.hash(
        connector.isConnected,
        connector.hasReadableSession,
        connector.selfPublicKeyHex,
        _bytesSignature(connector.selfPublicKey),
        connector.lastRadioName,
        connector.selfLatitude,
        connector.selfLongitude,
        connector.currentFreqHz,
        connector.currentBwHz,
        connector.currentSf,
        connector.currentTxPower,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is _MapConnectorSnapshot &&
        contactsSignature == other.contactsSignature &&
        markerSignature == other.markerSignature &&
        batterySignature == other.batterySignature &&
        uiSignature == other.uiSignature;
  }

  @override
  int get hashCode => Object.hash(
    contactsSignature,
    markerSignature,
    batterySignature,
    uiSignature,
  );
}

/// What the node markers are built from, as far as it changes between
/// builds: the visible contacts with their age, the repeaters' battery
/// readings and chemistry, the filters and the view flags, the selection,
/// the zoom bucket, the path trace, the wardrive highlight and answers, the
/// neighbour focus and the node's hash width, which cuts the overlap
/// prefixes. Not the contacts off the map: an advert from one of them used
/// to rebuild every marker.
class _NodeMarkersCacheKey {
  final int pathHashWidth;
  final int visibleContactsSignature;
  final int batterySignature;
  final _Freshness freshness;
  final double timeFilterHours;
  final bool keyPrefixEnabled;
  final String keyPrefix;
  final bool showDiscoveryContacts;
  final int batteryChemistrySignature;
  final bool showLabels;
  final String? selectedKey;
  final double zoom;
  final bool overlapsMode;
  final bool showRepeaters;
  final bool showChatNodes;
  final bool showOtherNodes;
  final bool isBuildingPathTrace;
  final bool clusterNodes;
  final int pathTraceSignature;
  final bool wardriveHighlightActive;
  final bool wardriveDisableClustering;
  final int wardriveAnsweredSignature;
  final int neighborFocusSignature;

  const _NodeMarkersCacheKey({
    required this.pathHashWidth,
    required this.visibleContactsSignature,
    required this.batterySignature,
    required this.freshness,
    required this.timeFilterHours,
    required this.keyPrefixEnabled,
    required this.keyPrefix,
    required this.showDiscoveryContacts,
    required this.batteryChemistrySignature,
    required this.showLabels,
    required this.selectedKey,
    required this.zoom,
    required this.overlapsMode,
    required this.showRepeaters,
    required this.showChatNodes,
    required this.showOtherNodes,
    required this.isBuildingPathTrace,
    required this.clusterNodes,
    required this.pathTraceSignature,
    required this.wardriveHighlightActive,
    required this.wardriveDisableClustering,
    required this.wardriveAnsweredSignature,
    required this.neighborFocusSignature,
  });

  @override
  bool operator ==(Object other) {
    return other is _NodeMarkersCacheKey &&
        pathHashWidth == other.pathHashWidth &&
        visibleContactsSignature == other.visibleContactsSignature &&
        batterySignature == other.batterySignature &&
        freshness == other.freshness &&
        timeFilterHours == other.timeFilterHours &&
        keyPrefixEnabled == other.keyPrefixEnabled &&
        keyPrefix == other.keyPrefix &&
        showDiscoveryContacts == other.showDiscoveryContacts &&
        batteryChemistrySignature == other.batteryChemistrySignature &&
        showLabels == other.showLabels &&
        selectedKey == other.selectedKey &&
        zoom == other.zoom &&
        overlapsMode == other.overlapsMode &&
        showRepeaters == other.showRepeaters &&
        showChatNodes == other.showChatNodes &&
        showOtherNodes == other.showOtherNodes &&
        isBuildingPathTrace == other.isBuildingPathTrace &&
        clusterNodes == other.clusterNodes &&
        pathTraceSignature == other.pathTraceSignature &&
        wardriveHighlightActive == other.wardriveHighlightActive &&
        wardriveDisableClustering == other.wardriveDisableClustering &&
        wardriveAnsweredSignature == other.wardriveAnsweredSignature &&
        neighborFocusSignature == other.neighborFocusSignature;
  }

  @override
  int get hashCode => Object.hashAll([
    pathHashWidth,
    visibleContactsSignature,
    batterySignature,
    freshness,
    timeFilterHours,
    keyPrefixEnabled,
    keyPrefix,
    showDiscoveryContacts,
    batteryChemistrySignature,
    showLabels,
    selectedKey,
    zoom,
    overlapsMode,
    showRepeaters,
    showChatNodes,
    showOtherNodes,
    isBuildingPathTrace,
    clusterNodes,
    pathTraceSignature,
    wardriveHighlightActive,
    wardriveDisableClustering,
    wardriveAnsweredSignature,
    neighborFocusSignature,
  ]);
}

class _GuessedLocation {
  final Contact contact;
  final LatLng position;
  final bool highConfidence;

  _GuessedLocation({
    required this.contact,
    required this.position,
    required this.highConfidence,
  });
}

/// Find the first valid `<lat>,<lon>` pair anywhere in a text message.
MarkerPayload? parseCoordinateText(String text) {
  for (final segment in CoordinateText.split(text)) {
    if (!segment.isCoordinate) continue;
    return MarkerPayload(
      position: LatLng(segment.latitude!, segment.longitude!),
      label: segment.text.trim(),
      flags: '',
    );
  }
  return null;
}

/// Build a normalized dedupe key for shared markers.
/// Keeps the same algorithm previously present in both chat and map screens.
String buildSharedMarkerKey({
  required String sourceId,
  required String label,
  required String fromName,
  required String flags,
  required bool isChannel,
}) {
  final normalizedLabel = label.trim().toLowerCase();
  final normalizedFrom = fromName.trim().toLowerCase();
  final normalizedFlags = flags.trim().toLowerCase();
  final scope = isChannel ? 'ch' : 'dm';
  return '$scope|$sourceId|$normalizedFrom|$normalizedLabel|$normalizedFlags';
}

class _WardriveCoverageResolutionOption {
  final int precision;
  final String title;
  final String subtitle;

  const _WardriveCoverageResolutionOption({
    required this.precision,
    required this.title,
    required this.subtitle,
  });
}

enum _WardriveCoverageBlockAction { delete }

class _WardriveCoverageBlock {
  final String hash;
  final int precision;

  const _WardriveCoverageBlock({required this.hash, required this.precision});
}

/// Signature provenance of the message a marker was parsed from, so the info
/// dialog can repeat the badge its chat bubble shows.
class _MarkerSignature {
  const _MarkerSignature({
    required this.status,
    required this.isOutgoing,
    required this.isSigned,
    required this.wasMcmpV3,
    required this.showFingerprint,
    this.verifiedSenderKeyHex,
    this.nameCollision = false,
  });

  final McmpSignatureStatus status;
  final bool isOutgoing;
  final bool isSigned;
  final bool wasMcmpV3;

  /// Direct chats authenticate by transport and never show a fingerprint.
  final bool showFingerprint;
  final String? verifiedSenderKeyHex;
  final bool nameCollision;

  bool get isVisible => McmpSignatureBadge.isVisible(
    status: status,
    isOutgoing: isOutgoing,
    wasMcmpV3: wasMcmpV3,
  );
}

class _SharedMarker {
  final String id;
  final LatLng position;
  final String label;
  final String flags;
  final String fromName;
  final String sourceLabel;
  final DateTime timestamp;
  final bool isChannel;
  final bool isPublicChannel;

  /// Channel this came from, for looking up the per-channel marker style and
  /// for sending a delete command back. Null for a direct chat.
  final String? channelName;
  final int? channelIndex;

  /// Contact this came from, for sending a delete command back. Null for a
  /// channel; exactly one of the two is set.
  final String? contactKeyHex;

  /// The message text this marker was parsed from, which is also what a
  /// `del:` command names.
  final String sourceText;

  /// A pin of ours the mesh has not confirmed yet — no repeat heard on a
  /// channel, no delivery receipt in a chat. It spins until one arrives.
  final bool pendingDelivery;

  /// A "remove for everyone" of ours is on its way out but unconfirmed. The
  /// pin stays, faded, until it is.
  final bool pendingRemoval;

  /// A pin of ours whose send gave up. Struck through rather than spinning:
  /// it is over, not in progress.
  final bool failedDelivery;

  /// Signature of that same message; see [_MarkerSignature].
  final _MarkerSignature? signature;
  final List<LatLng> history;

  _SharedMarker({
    required this.id,
    required this.position,
    required this.label,
    required this.flags,
    required this.fromName,
    required this.sourceLabel,
    required this.timestamp,
    required this.isChannel,
    required this.isPublicChannel,
    this.channelName,
    this.channelIndex,
    this.contactKeyHex,
    this.sourceText = '',
    this.pendingDelivery = false,
    this.pendingRemoval = false,
    this.failedDelivery = false,
    this.signature,
    this.history = const [],
  });

  _SharedMarker copyWithHistory(
    List<LatLng> newHistory, {
    bool pendingRemoval = false,
  }) {
    return _SharedMarker(
      id: id,
      position: position,
      label: label,
      flags: flags,
      fromName: fromName,
      sourceLabel: sourceLabel,
      timestamp: timestamp,
      isChannel: isChannel,
      isPublicChannel: isPublicChannel,
      channelName: channelName,
      channelIndex: channelIndex,
      contactKeyHex: contactKeyHex,
      sourceText: sourceText,
      pendingDelivery: pendingDelivery,
      pendingRemoval: pendingRemoval,
      failedDelivery: failedDelivery,
      signature: signature,
      history: newHistory,
    );
  }
}
