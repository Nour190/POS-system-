import 'package:get_it/get_it.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../network/network_info.dart';

/// Global service locator instance
final getIt = GetIt.instance;

/// Setup dependency injection for the app
void setupServiceLocator() {
  // External dependencies
  getIt.registerSingleton<Connectivity>(Connectivity());

  // Core services
  _setupCoreServices();

  // Features
  _setupAuthFeature();
  _setupOrdersFeature();
}

void _setupCoreServices() {
  // Register network info
  getIt.registerSingleton<NetworkInfo>(
    NetworkInfoImpl(getIt<Connectivity>()),
  );
}

void _setupAuthFeature() {
  // TODO: Register auth cubits, usecases, and repositories
}

void _setupOrdersFeature() {
  // TODO: Register orders cubits, usecases, and repositories
}
