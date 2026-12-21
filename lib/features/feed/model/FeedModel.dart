import 'package:flutter/foundation.dart';

class Feed {
  final String amount;
  final String reference;
  final String? internalReference;
  final String? notes;
  final String? date;

  Feed({
    required this.amount,
    required this.reference,
    required this.date,
    this.internalReference,
    this.notes,
  });

  factory Feed.fromJson(Map<String, dynamic> json) {
    print(json['reference']);
    return Feed(
      reference: json['reference'] as String,
      amount: json['amount'] as String,
      date: json['date'] as String,
    );
  }

  factory Feed.fromWsMessage(String rawData) {
    final parts = rawData.split('|');
    print("rawData $rawData");
    final date = parts[0];
    final amount = parts[1];
    final reference = parts[2];

    String? note;
    String? internalReference;

    for (final part in parts[3].split(";")) {
      final kv = part.split(':');
      if (kv[0] == 'note') note = kv[1];
      if (kv[0] == 'internal_reference') internalReference = kv[1];
    }

    print("parts ${date} ${internalReference} ${note}");

    return Feed(
      amount: amount,
      date: date,
      reference: reference,
      internalReference: internalReference,
      notes: note,
    );
  }

  static  Stream<List<Feed>> mergeWebsocketWithPolling(
    Stream<Feed> fromWebSocket,
    List<dynamic> fromPolling,
  ) async* {
    List<Feed> res = [];
    for (final raw in fromPolling) {
      res.add(raw);
    }
    await for (final wsItem in fromWebSocket) {
      res.add(wsItem);
    }
    print("all the res here");
    yield res;
  }
}
