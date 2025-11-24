import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'dart:async';

class ConnectivityViewModel extends ChangeNotifier {
  final Connectivity _connectivity = Connectivity();
  final InternetConnectionChecker _internetChecker = InternetConnectionChecker();
  bool _isConnected = true;
  bool _wasOffline = false;
  bool _showOnlineBanner = false;
  Timer? _onlineBannerTimer;
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  bool get isConnected => _isConnected;
  bool get wasOffline => _wasOffline;
  bool get showOnlineBanner => _showOnlineBanner;

  ConnectivityViewModel() {
    _init();
  }

  Future<void> _init() async {
    debugPrint('🔌 ConnectivityViewModel: Initializing...');
    // Check initial connectivity
    await _checkConnectivity();
    
    // Listen to connectivity changes
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((result) {
      debugPrint('🔌 ConnectivityViewModel: Connectivity changed - $result');
      _checkConnectivity();
    });
    
    debugPrint('🔌 ConnectivityViewModel: Listening to connectivity changes');
  }

  List<ConnectivityResult> _normalizeConnectivityResult(dynamic result) {
    if (result is List<ConnectivityResult>) {
      return result;
    } else if (result is ConnectivityResult) {
      return [result];
    } else {
      // Fallback: assume no connection
      return [ConnectivityResult.none];
    }
  }

  Future<void> _checkConnectivity() async {
    try {
      debugPrint('🔌 ConnectivityViewModel: Checking connectivity...');
      
      // First check network connection
      final connectivityResult = await _connectivity.checkConnectivity();
      debugPrint('🔌 ConnectivityViewModel: Network result - $connectivityResult');
      
      // Normalize result to List<ConnectivityResult>
      final results = _normalizeConnectivityResult(connectivityResult);
      
      // Check if we have network connection
      final hasNetwork = results.isNotEmpty && 
                        !results.contains(ConnectivityResult.none);
      
      if (!hasNetwork) {
        // No network connection - definitely offline
        debugPrint('🔌 ConnectivityViewModel: No network connection');
        _updateConnectivity(false);
        return;
      }
      
      // We have network, now check actual internet access with timeout
      debugPrint('🔌 ConnectivityViewModel: Checking internet access...');
      try {
        final hasInternet = await _internetChecker.hasConnection
            .timeout(const Duration(seconds: 5), onTimeout: () {
          debugPrint('🔌 ConnectivityViewModel: Internet check timed out, assuming offline');
          return false; // If timeout, assume offline (no internet)
        });
        debugPrint('🔌 ConnectivityViewModel: Internet access - $hasInternet');
        _updateConnectivity(hasInternet);
      } catch (e) {
        debugPrint('🔌 ConnectivityViewModel: Internet check error: $e, assuming offline');
        // If internet check fails, assume offline (no internet)
        _updateConnectivity(false);
      }
    } catch (e) {
      debugPrint('🔌 ConnectivityViewModel: Error checking connectivity: $e');
      // On error, check if we at least have network
      try {
        final connectivityResult = await _connectivity.checkConnectivity();
        final results = _normalizeConnectivityResult(connectivityResult);
        final hasNetwork = results.isNotEmpty && 
                          !results.contains(ConnectivityResult.none);
        debugPrint('🔌 ConnectivityViewModel: Fallback check - hasNetwork: $hasNetwork');
        _updateConnectivity(hasNetwork);
      } catch (_) {
        debugPrint('🔌 ConnectivityViewModel: Fallback check also failed, assuming offline');
        _updateConnectivity(false);
      }
    }
  }

  void _updateConnectivity(bool hasInternet) {
    final wasOfflineBefore = !_isConnected;
    _isConnected = hasInternet;
    
    debugPrint('🔌 ConnectivityViewModel: _isConnected = $_isConnected, wasOfflineBefore = $wasOfflineBefore');
    
    if (!_isConnected) {
      // User is offline - show red banner
      debugPrint('🔌 ConnectivityViewModel: OFFLINE - Showing red banner');
      _wasOffline = true;
      _showOnlineBanner = false;
      _onlineBannerTimer?.cancel();
    } else if (wasOfflineBefore && _isConnected) {
      // User was offline and now online - show green banner for few seconds
      debugPrint('🔌 ConnectivityViewModel: BACK ONLINE - Showing green banner for 3 seconds');
      _showOnlineBanner = true;
      _onlineBannerTimer?.cancel();
      _onlineBannerTimer = Timer(const Duration(seconds: 3), () {
        debugPrint('🔌 ConnectivityViewModel: Hiding green banner after 3 seconds');
        _showOnlineBanner = false;
        _wasOffline = false;
        notifyListeners();
      });
    } else {
      // User is online and was already online - don't show banner
      if (wasOfflineBefore == false && _isConnected) {
        debugPrint('🔌 ConnectivityViewModel: ONLINE (already was) - No banner');
      }
      _showOnlineBanner = false;
      if (!wasOfflineBefore) {
        _wasOffline = false;
      }
      _onlineBannerTimer?.cancel();
    }
    
    debugPrint('🔌 ConnectivityViewModel: State - isConnected: $_isConnected, showOnlineBanner: $_showOnlineBanner, wasOffline: $_wasOffline');
    notifyListeners();
  }

  @override
  void dispose() {
    _onlineBannerTimer?.cancel();
    _connectivitySubscription?.cancel();
    super.dispose();
  }
}

