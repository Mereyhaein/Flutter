import 'package:flutter/material.dart';

import '../../../core/api/api_exception.dart';

class UsersErrorView extends StatelessWidget {
  const UsersErrorView({super.key, required this.error, required this.onRetry});

  final ApiException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final (message, retryable) = switch (error) {
      NoConnectionException() => ('No connection', true),
      ServerException(:final status) => ('Server error: $status', true),
      NotFoundException() => ('Not found', false),
      UnauthorizedException() => ('Unauthorized', false),
      BadResponseException() => ('Bad response from server', true),
    };

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          if (retryable) ...[
            const SizedBox(height: 12),
            ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ],
      ),
    );
  }
}
