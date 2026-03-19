import 'package:flutter_test/flutter_test.dart';
import 'package:aru37/services/logger_service.dart';

void main() {
  group('LoggerService Singleton tests', () {
    test('returns the same instance every time', () {
      final logger1 = LoggerService();
      final logger2 = LoggerService();
      final logger3 = LoggerService();

      expect(identical(logger1, logger2), true);
      expect(identical(logger2, logger3), true);
      expect(identical(logger1, logger3), true);
    });

    test('singleton is created only once', () {
      final initialCount = LoggerService.creationCount;

      LoggerService();
      LoggerService();
      LoggerService();

      expect(LoggerService.creationCount, initialCount);
    });

    test('logs are shared because instance is the same', () {
      final logger1 = LoggerService();
      final logger2 = LoggerService();

      logger1.clear();
      logger1.log('Test message');

      expect(logger2.logs.length, 1);
      expect(logger2.logs.first.contains('Test message'), true);
    });
  });
}