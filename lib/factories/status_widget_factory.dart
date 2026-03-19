import 'package:flutter/material.dart';
import '../models/status_type.dart';

class StatusWidgetFactory {
  static Widget create(
    StatusType status, {
    String message = '',
  }) {
    switch (status) {
      case StatusType.loading:
        return const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Loading...'),
          ],
        );

      case StatusType.success:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 48),
            const SizedBox(height: 12),
            Text(message.isEmpty ? 'Success' : message),
          ],
        );

      case StatusType.error:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error, color: Colors.red, size: 48),
            const SizedBox(height: 12),
            Text(message.isEmpty ? 'Error' : message),
          ],
        );
    }
  }
}