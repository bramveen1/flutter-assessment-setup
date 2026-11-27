import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:setup_check/status.dart';

const apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://localhost:3334',
);

void main() {
  runApp(StatusApp(dio: Dio(BaseOptions(baseUrl: apiUrl))));
}

class StatusApp extends StatelessWidget {
  const StatusApp({super.key, required this.dio});

  final Dio dio;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Interview setup check',
    home: StatusCard(dio: dio),
  );
}

class StatusCard extends StatelessWidget {
  const StatusCard({super.key, required this.dio});

  final Dio dio;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Interview setup check')),
    body: Center(
      child: FutureBuilder<String>(
        future: fetchStatus(dio),
        builder: (context, snapshot) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Status: ${snapshot.data ?? 'checking…'}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const Gap(16),
            Text('Time in the Netherlands: ${dutchClock(DateTime.now())}'),
          ],
        ),
      ),
    ),
  );
}
