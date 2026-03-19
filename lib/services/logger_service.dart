import 'package:flutter/foundation.dart';

class LoggerService extends ChangeNotifier {
  LoggerService._internal() {
    _creationCount++;
  }

  static final LoggerService _instance = LoggerService._internal();

  factory LoggerService() {
    return _instance;
  }

  static int _creationCount = 0;

  static int get creationCount => _creationCount;

  final List<String> _logs = [];

  void log(String message) {
    final logMessage =
        '[${DateTime.now().toIso8601String()}] $message';
    _logs.add(logMessage);
    debugPrint(logMessage); 
    notifyListeners();
  }

  List<String> get logs => List.unmodifiable(_logs);

  void clear() {
    _logs.clear();
    notifyListeners();
  }
}