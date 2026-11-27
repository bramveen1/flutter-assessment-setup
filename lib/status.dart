import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

bool _loaded = false;

/// The time in the Netherlands, e.g. `14:00`. Proves the time zone data works.
String dutchClock(DateTime instant) {
  if (!_loaded) {
    tz_data.initializeTimeZones();
    _loaded = true;
  }
  final local = tz.TZDateTime.from(instant, tz.getLocation('Europe/Amsterdam'));
  return DateFormat.Hm().format(local);
}

/// Asks the ping server for its status: `ok`, or the reason it could not be reached.
Future<String> fetchStatus(Dio dio) async {
  try {
    final response = await dio.get<Map<String, dynamic>>('/health');
    return response.data?['status'] as String? ?? 'unexpected answer';
  } on DioException catch (error) {
    return 'not reachable (${error.type.name}). Is `dart run tool/ping_server.dart` running?';
  }
}
