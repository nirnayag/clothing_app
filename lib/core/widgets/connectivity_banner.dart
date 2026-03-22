import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/connectivity_service.dart';

class ConnectivityBanner extends StatelessWidget {
  final Widget child;

  const ConnectivityBanner({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final connectivityService = Get.find<ConnectivityService>();
    
    return Obx(() {
      final isConnected = connectivityService.isConnected.value;
      
      return Column(
        children: [
          if (!isConnected)
            Container(
              width: double.infinity,
              color: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              child: Row(
                children: [
                  const Icon(
                    Icons.wifi_off,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: Text(
                      'No internet connection. Please check your network settings.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                          ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.refresh,
                      color: Colors.white,
                    ),
                    onPressed: () async {
                      await connectivityService.checkConnectivity();
                    },
                  ),
                ],
              ),
            ),
          Expanded(child: child),
        ],
      );
    });
  }
}
