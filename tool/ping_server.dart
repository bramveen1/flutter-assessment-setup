import 'dart:io';

import 'ping.dart';

/// Serves http://localhost:3334/health, like the mock API of the exercise.
Future<void> main() async {
  final server = await _bind(3334);
  stdout.writeln(
    'Ping server on http://localhost:3334/health (Ctrl+C to stop)',
  );
  await for (final request in server) {
    final (status, body) = ping(request.uri.path);
    request.response
      ..headers.set('Access-Control-Allow-Origin', '*')
      ..statusCode = status
      ..headers.contentType = ContentType.json
      ..write(body);
    await request.response.close();
  }
}

Future<HttpServer> _bind(int port) async {
  try {
    return await HttpServer.bind(
      InternetAddress.loopbackIPv6,
      port,
      v6Only: false,
    );
  } on SocketException {
    return HttpServer.bind(InternetAddress.loopbackIPv4, port);
  }
}
