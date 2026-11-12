import 'package:flutter_todo/core/network/network_status.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'network_status_provider.g.dart';

@Riverpod(keepAlive: true, dependencies: [])
NetworkStatus networkStatus(Ref ref) => ConnectivityNetworkStatus();

@Riverpod(keepAlive: true, dependencies: [networkStatus])
Stream<bool> online(Ref ref) {
  return ref.watch(networkStatusProvider).watchOnline();
}
