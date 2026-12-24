import 'dart:async';

import 'package:flutter/foundation.dart';

enum RegionFetchPhase {
  preparing, discovering, waitingForDiscovery, requesting, waitingForRegions,
  responseReceived, requestTimedOut, requestFailed, completed, noRepeaters, interrupted,
}

/// One results window owns one fetch, including its cancellation signal.
class RegionFetchResults extends ChangeNotifier {
  final _regions = <String>{};
  final _cancelled = Completer<void>();
  bool _isFetching = true;
  RegionFetchPhase _phase = RegionFetchPhase.preparing;
  int _discoverySeconds = 0;
  int _discoveredRepeaters = 0;
  int _queryTotal = 0;
  int _currentQuery = 0;
  int _responses = 0;
  int _timeouts = 0;
  int _errors = 0;
  bool _discoveryCompleted = false;
  bool _interrupted = false;

  bool get isFetching => _isFetching;
  bool get isCancelled => _cancelled.isCompleted;
  Future<void> get cancelled => _cancelled.future;
  List<String> get regions => _regions.toList()..sort();
  RegionFetchPhase get phase => _phase;
  int get discoverySeconds => _discoverySeconds;
  int get discoveredRepeaters => _discoveredRepeaters;
  int get queryTotal => _queryTotal;
  int get currentQuery => _currentQuery;
  int get responses => _responses;
  int get timeouts => _timeouts;
  int get errors => _errors;

  bool get _canUpdate => _isFetching && !isCancelled;

  void startDiscovery(int seconds) {
    if (!_canUpdate) return;
    _discoverySeconds = seconds;
    _phase = RegionFetchPhase.discovering;
    notifyListeners();
  }

  void waitForDiscovery() {
    if (!_canUpdate) return;
    _phase = RegionFetchPhase.waitingForDiscovery;
    notifyListeners();
  }

  void discovered(int count) {
    if (!_canUpdate || count == _discoveredRepeaters) return;
    _discoveredRepeaters = count;
    notifyListeners();
  }

  void endDiscovery() {
    if (!_canUpdate) return;
    _discoveryCompleted = true;
  }

  void setQueryTotal(int count) {
    if (!_canUpdate) return;
    _queryTotal = count;
  }

  void startQuery() {
    if (!_canUpdate) return;
    _currentQuery++;
    if (_queryTotal < _currentQuery) _queryTotal = _currentQuery;
    _phase = RegionFetchPhase.requesting;
    notifyListeners();
  }

  void waitForRegions() {
    if (!_canUpdate) return;
    _phase = RegionFetchPhase.waitingForRegions;
    notifyListeners();
  }

  void receivedResponse(Iterable<String> regions) {
    if (!_canUpdate) return;
    _responses++;
    _regions.addAll(regions);
    _phase = RegionFetchPhase.responseReceived;
    notifyListeners();
  }

  void recordTimeout() {
    if (!_canUpdate) return;
    _timeouts++;
    _phase = RegionFetchPhase.requestTimedOut;
    notifyListeners();
  }

  void recordError() {
    if (!_canUpdate) return;
    _errors++;
    _phase = RegionFetchPhase.requestFailed;
    notifyListeners();
  }

  void interrupt() {
    if (!_canUpdate) return;
    _interrupted = true;
    _phase = RegionFetchPhase.interrupted;
    notifyListeners();
  }

  void addAll(Iterable<String> regions) {
    if (isCancelled || !_isFetching) return;
    final previous = _regions.length;
    _regions.addAll(regions);
    if (_regions.length != previous) notifyListeners();
  }

  void finish() {
    if (!_isFetching) return;
    _isFetching = false;
    _phase = _interrupted ? RegionFetchPhase.interrupted
        : _errors > 0 ? RegionFetchPhase.requestFailed
        : _discoveryCompleted && _queryTotal == 0 ? RegionFetchPhase.noRepeaters
        : RegionFetchPhase.completed;
    if (!isCancelled) notifyListeners();
  }

  void cancel() {
    if (!isCancelled) _cancelled.complete();
  }

  @override
  void dispose() {
    cancel();
    super.dispose();
  }
}
