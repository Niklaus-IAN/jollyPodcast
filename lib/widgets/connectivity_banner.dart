import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jollyapp/viewmodels/connectivity_viewmodel.dart';

class ConnectivityBanner extends StatelessWidget {
  final Widget child;

  const ConnectivityBanner({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityViewModel>(
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            child!,
            if (!viewModel.isConnected)
              // Red banner for offline
              Positioned(
                bottom: 70, // Position above bottom nav bar (which is 70px high)
                left: 0,
                right: 0,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  color: Colors.red,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.wifi_off, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Offline',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else if (viewModel.showOnlineBanner)
              // Green banner for online (only shows when coming back online)
              Positioned(
                bottom: 70, // Position above bottom nav bar (which is 70px high)
                left: 0,
                right: 0,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  color: Colors.green,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.wifi, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Online',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
      child: child,
    );
  }
}

