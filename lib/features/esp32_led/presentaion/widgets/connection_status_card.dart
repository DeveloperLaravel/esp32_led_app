import 'package:flutter/material.dart';

class ConnectionStatusCard
    extends StatelessWidget {
  const ConnectionStatusCard({
    required this.isConnected,
    required this.message,
    super.key,
  });

  final bool isConnected;
  final String message;

  @override
  Widget build(BuildContext context) {
    final color = isConnected
        ? Colors.green
        : Colors.red;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius:
            BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            isConnected
                ? Icons.wifi
                : Icons.wifi_off,
            color: color,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message),
          ),
        ],
      ),
    );
  }
}