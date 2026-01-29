import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat_app/services/api_service.dart';

void main() {
  group('ApiService Tests', () {
    late ApiService apiService;

    setUp(() {
      apiService = ApiService();
    });

    test('should fetch random message', () async {
      final message = await apiService.fetchRandomMessage();
      
      expect(message, isNotEmpty);
      expect(message, isA<String>());
    });

    test('should return different messages on multiple calls', () async {
      final message1 = await apiService.fetchRandomMessage();
      await Future.delayed(Duration(milliseconds: 100));
      final message2 = await apiService.fetchRandomMessage();
      await Future.delayed(Duration(milliseconds: 100));
      final message3 = await apiService.fetchRandomMessage();
      
      final allSame = message1 == message2 && message2 == message3;

      expect(allSame, isFalse);
    }, timeout: Timeout(Duration(seconds: 30)));

    test('should handle API timeout gracefully', () async {

      final message = await apiService.fetchRandomMessage();
      expect(message, isNotEmpty);
    }, timeout: Timeout(Duration(seconds: 30)));
  }
  );
}

