import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/auth_service.dart';

class TokenTestScreen extends StatefulWidget {
  const TokenTestScreen({Key? key}) : super(key: key);

  @override
  State<TokenTestScreen> createState() => _TokenTestScreenState();
}

class _TokenTestScreenState extends State<TokenTestScreen> {
  final AuthService _authService = Get.find<AuthService>();
  String _result = 'No test run yet';
  String? _token;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _checkToken();
  }

  Future<void> _checkToken() async {
    setState(() {
      _isLoading = true;
    });

    try {
      _token = await _authService.getToken();
      setState(() {
        _result = _token != null && _token!.isNotEmpty
            ? 'Token exists: ${_token!.substring(0, 10)}...'
            : 'No token found';
      });
    } catch (e) {
      setState(() {
        _result = 'Error checking token: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _testTokenStorage() async {
    setState(() {
      _isLoading = true;
      _result = 'Testing token storage...';
    });

    try {
      final success = await _authService.testTokenStorage();
      setState(() {
        _result = success
            ? 'Token storage test passed!'
            : 'Token storage test failed!';
      });
      await _checkToken();
    } catch (e) {
      setState(() {
        _result = 'Error testing token storage: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Token Test'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Current Token Status:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(_result),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _testTokenStorage,
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Test Token Storage'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _isLoading ? null : _checkToken,
              child: const Text('Check Current Token'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Note: This screen is for testing purposes only. It allows you to verify that token storage is working correctly.',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
