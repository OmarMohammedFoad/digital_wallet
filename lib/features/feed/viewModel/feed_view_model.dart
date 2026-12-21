import 'dart:async';
import 'package:digital_wallet/features/feed/data/feed_repository.dart';
import 'package:digital_wallet/features/feed/model/FeedModel.dart';
import 'package:flutter/foundation.dart';

class FeedViewModel extends ChangeNotifier {
  FeedViewModel(this._repository);

  final FeedRepository _repository;
  final List<Feed> _feeds = [];
  StreamSubscription<Feed>? _liveSubscription;
  bool _disposed = false;

  List<Feed> get feeds => List.unmodifiable(_feeds);
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadFeeds() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    await _liveSubscription?.cancel();

    final buffer = <Feed>[];
    var historyReady = false;

    _liveSubscription = _repository.watchLiveFeeds().listen(
          (feed) {
        if (!historyReady) {
          buffer.add(feed);
        } else if (_insert(feed)) {
          notifyListeners();
        }
      },
      onError: (Object error) {
        errorMessage = error.toString();
        notifyListeners();
      },
    );

    try {
      final history = await _repository.listFeeds();
      _feeds
        ..clear()
        ..addAll(history);
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      for (final feed in buffer) {
        _insert(feed);
      }
      historyReady = true;
      isLoading = false;
      notifyListeners();
    }
  }

  bool _insert(Feed feed) {
    if (_feeds.any((f) => f.reference == feed.reference)) return false;
    _feeds.insert(0, feed);
    return true;
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  void reconnect(){
    _liveSubscription!.resume();
  }

  void pause(){
    _liveSubscription!.pause();
  }

  @override
  void dispose() {
    _disposed = true;
    _liveSubscription?.cancel();
    _repository.dispose();
    super.dispose();
  }
}