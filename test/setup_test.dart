import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setup_check/main.dart';
import 'package:setup_check/status.dart';

import '../tool/ping.dart';

/// Answers Dio from [ping] in memory, the way the exercise's tests use its mock API.
class _PingAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final (status, body) = ping(options.uri.path);
    return ResponseBody.fromString(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('the ping server answers ok', () {
    expect(ping('/health'), (200, '{"status":"ok"}'));
  });

  testWidgets('Flutter renders the status page', (tester) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3334'))
      ..httpClientAdapter = _PingAdapter();
    await tester.pumpWidget(StatusApp(dio: dio));
    await tester.pumpAndSettle();
    expect(find.text('Status: ok'), findsOneWidget);
  });

  test('time zone data knows Dutch summer and winter time', () {
    expect(dutchClock(DateTime.utc(2026, 7, 1, 12)), '14:00');
    expect(dutchClock(DateTime.utc(2026, 1, 15, 12)), '13:00');
  });
}
