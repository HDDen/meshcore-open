import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/region_fetch_results.dart';

void main() {
  test('discovery window completion is not a region-query timeout', () {
    final results = RegionFetchResults();
    addTearDown(results.dispose);
    results.startDiscovery(60);
    results.waitForDiscovery();
    results.discovered(2);
    expect(results.phase, RegionFetchPhase.waitingForDiscovery);
    expect(results.discoveredRepeaters, 2);
    expect(results.discoverySeconds, 60);
    results.endDiscovery();
    results.setQueryTotal(2);
    for (var index = 0; index < 2; index++) {
      results.startQuery();
      results.waitForRegions();
      results.receivedResponse(['shared', 'shared']);
    }
    results.finish();
    expect(results.phase, RegionFetchPhase.completed);
    expect(results.isFetching, isFalse);
    expect(results.responses, 2);
    expect(results.queryTotal, 2);
    expect(results.regions, ['shared']);
    expect(results.timeouts, 0);
  });

  test('partial results survive a later query timeout and remain distinguishable from failure', () {
    final results = RegionFetchResults();
    addTearDown(results.dispose);
    results.setQueryTotal(2);
    results.startQuery();
    results.receivedResponse(['zeta', 'alpha']);
    results.startQuery();
    results.waitForRegions();
    results.recordTimeout();
    expect(results.phase, RegionFetchPhase.requestTimedOut);
    results.finish();
    expect(results.phase, RegionFetchPhase.completed);
    expect(results.timeouts, 1);
    expect(results.errors, 0);
    expect(results.responses, 1);
    expect(results.regions, ['alpha', 'zeta']);
  });

  test('empty discovery, rejected command and lost connection have distinct outcomes', () {
    final empty = RegionFetchResults()..startDiscovery(60)..endDiscovery()..finish();
    final failed = RegionFetchResults()..recordError()..finish();
    final interrupted = RegionFetchResults()..interrupt()..finish();
    addTearDown(empty.dispose);
    addTearDown(failed.dispose);
    addTearDown(interrupted.dispose);
    expect(empty.phase, RegionFetchPhase.noRepeaters);
    expect(empty.timeouts, 0);
    expect(failed.phase, RegionFetchPhase.requestFailed);
    expect(failed.errors, 1);
    expect(interrupted.phase, RegionFetchPhase.interrupted);
  });

  test('cancelled searches ignore late responses, errors and progress notifications', () {
    final results = RegionFetchResults();
    addTearDown(results.dispose);
    results.setQueryTotal(1);
    results.startQuery();
    results.receivedResponse(['saved']);
    var notifications = 0;
    results.addListener(() => notifications++);
    results.cancel();
    results.discovered(99);
    results.receivedResponse(['late']);
    results.recordTimeout();
    results.recordError();
    results.finish();
    expect(results.regions, ['saved']);
    expect(results.responses, 1);
    expect(results.timeouts, 0);
    expect(results.errors, 0);
    expect(notifications, 0);
  });
}
