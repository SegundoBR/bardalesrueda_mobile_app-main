import 'dart:async';

class RetryHelper {
  static Future<T> run<T>({
    required Future<T> Function() task,
    int maxAttempts = 2,
    Duration delay = const Duration(milliseconds: 250),
    bool Function(Object error)? shouldRetry,
  }) async {
    Object? lastError;

    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        return await task();
      } catch (error) {
        lastError = error;
        final canRetry = shouldRetry?.call(error) ?? true;
        if (!canRetry || attempt == maxAttempts) {
          rethrow;
        }

        await Future<void>.delayed(delay * attempt);
      }
    }

    throw lastError!;
  }
}
