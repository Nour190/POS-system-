import 'package:connectivity_plus/connectivity_plus.dart';

/// Interface for network status checking
abstract class NetworkInfo {
  Future<bool> isConnected();
}

/// Implementation using connectivity_plus
class NetworkInfoImpl implements NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfoImpl(this._connectivity);

  @override
  Future<bool> isConnected() async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }
}
