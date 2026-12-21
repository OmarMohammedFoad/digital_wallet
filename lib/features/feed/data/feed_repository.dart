import 'package:digital_wallet/core/network/dio_client.dart';
import 'package:digital_wallet/core/network/webSocket.dart';
import 'package:digital_wallet/features/feed/model/FeedModel.dart';
import 'package:dio/dio.dart';

class FeedRepository {
  FeedRepository({WebSocketClient? socket})
      : _socket = socket ?? WebSocketClient('ws://192.168.1.106:3000/ws');

  final dio = DioClient.instance;
  final WebSocketClient _socket;
  bool _started = false;

  Future<List<Feed>> listFeeds() async {
    try {
      final response = await dio.get('feed');
      return (response.data as List)
          .map((feed) => Feed.fromJson(feed as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Stream<Feed> watchLiveFeeds() {
    if (!_started) {
      _socket.connect();
      _started = true;
    }
    return _socket.messages.map(Feed.fromWsMessage);
  }

  void dispose() {
    _socket.dispose();
  }

  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Connection timed out. Please try again.');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        return Exception('Server error ($statusCode).');
      case DioExceptionType.connectionError:
        return Exception('No internet connection.');
      default:
        return Exception('Unexpected network error occurred.');
    }
  }
}