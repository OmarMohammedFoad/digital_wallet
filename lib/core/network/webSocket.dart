import 'dart:async';
import 'dart:math';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;

class WebSocketClient {
  final String url;

  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _subscription;
  final StreamController<String> _controller = StreamController<String>.broadcast();
  String? _lastMessage;

  Timer? _reconnectTimer;
  int _retrySeconds = 1;
  bool _manuallyDisconnected = false;

  WebSocketClient(this.url);

  Stream<String> get messages {
    late StreamController<String> out;
    StreamSubscription<String>? sub;

    out = StreamController<String>(
      onListen: () {
        final last = _lastMessage;
        if (last != null) out.add(last);
        sub = _controller.stream.listen(
          out.add,
          onError: out.addError,
          onDone: out.close,
        );
      },
      onCancel: () => sub?.cancel(),
    );

    return out.stream;
  }

  void connect() {
    _manuallyDisconnected = false;
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    _channel?.sink.close();

    final channel = WebSocketChannel.connect(Uri.parse(url));
    _channel = channel;

    channel.ready.then((_) {
      if (_channel == channel) {
        _retrySeconds = 1;
        print('Connected to $url');
      }
    }).catchError((error) {
      print("error=> ${error}");
    });

    _subscription = channel.stream.listen(
          (data) {
        final message = data.toString();
        _lastMessage = message;
        if (!_controller.isClosed) _controller.add(message);
      },
      onDone: _handleDisconnect,
      onError: (_) => _handleDisconnect(),
      cancelOnError: true,
    );
  }

  void _handleDisconnect() {
    if (_manuallyDisconnected) return;

    _channel = null;
    _subscription = null;
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    _reconnectTimer?.cancel();

    final delay = _retrySeconds;
    _retrySeconds = min(_retrySeconds * 2, 64);

    print('Reconnecting in $delay seconds...');
    _reconnectTimer = Timer(Duration(seconds: delay), connect);
  }

  void send(String message) {
    _channel?.sink.add(message);
  }

  void disconnect() {
    _manuallyDisconnected = true;
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    _channel?.sink.close(status.goingAway);
    _channel = null;
    _subscription = null;
  }

  void dispose() {
    disconnect();
    _controller.close();
  }
}