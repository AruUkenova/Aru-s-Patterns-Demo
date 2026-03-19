import 'package:flutter/material.dart';
import '../factories/api_response_factory.dart';
import '../factories/status_widget_factory.dart';
import '../models/api_response.dart';
import '../models/status_type.dart';
import '../services/logger_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LoggerService _logger = LoggerService();

  StatusType _status = StatusType.success;
  String _statusMessage = 'Press a button';
  String _resultText = 'No data yet';

  @override
  void initState() {
    super.initState();
    _logger.log('HomeScreen initialized');
  }

  Future<void> _loadUser() async {
    _logger.log('Load user started');

    setState(() {
      _status = StatusType.loading;
      _statusMessage = 'Loading user...';
    });

    await Future.delayed(const Duration(seconds: 1));

    final fakeJson = {
      'id': 1,
      'name': 'Alice',
    };

    final ApiResponse response = ApiResponseFactory.parse(
      ApiResponseType.user,
      fakeJson,
    );

    setState(() {
      _status = StatusType.success;
      _statusMessage = 'User loaded successfully';
      _resultText = response.toString();
    });

    _logger.log('User loaded: $response');
  }

  Future<void> _loadProduct() async {
    _logger.log('Load product started');

    setState(() {
      _status = StatusType.loading;
      _statusMessage = 'Loading product...';
    });

    await Future.delayed(const Duration(seconds: 1));

    final fakeJson = {
      'id': 101,
      'title': 'Phone',
      'price': 999.99,
    };

    final ApiResponse response = ApiResponseFactory.parse(
      ApiResponseType.product,
      fakeJson,
    );

    setState(() {
      _status = StatusType.success;
      _statusMessage = 'Product loaded successfully';
      _resultText = response.toString();
    });

    _logger.log('Product loaded: $response');
  }

  void _showError() {
    _logger.log('Error state shown');

    setState(() {
      _status = StatusType.error;
      _statusMessage = 'Something went wrong';
      _resultText = 'No valid data';
    });
  }

  @override
  Widget build(BuildContext context) {
    final statusWidget = StatusWidgetFactory.create(
      _status,
      message: _statusMessage,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Patterns Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Center(child: statusWidget),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                title: const Text('Parsed result'),
                subtitle: Text(_resultText),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: _loadUser,
                  child: const Text('Load User'),
                ),
                ElevatedButton(
                  onPressed: _loadProduct,
                  child: const Text('Load Product'),
                ),
                OutlinedButton(
                  onPressed: _showError,
                  child: const Text('Show Error'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: AnimatedBuilder(
                animation: _logger,
                builder: (context, _) {
                  final logs = _logger.logs.reversed.toList();

                  return Card(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: logs.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(logs[index]),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}