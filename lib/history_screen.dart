// history_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/qr_code_bloc.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan History")),
      body: BlocBuilder<QRBloc, QRState>(
        builder: (context, state) {
          if (state is QRScanHistory) {
            if (state.history.isEmpty) {
              return const Center(child: Text("No scan history available."));
            }
            return ListView.builder(
              itemCount: state.history.length,
              itemBuilder: (context, index) {
                final record = state.history[index];
                return ListTile(
                  title: Text(record.result),
                  subtitle: Text(record.timestamp.toString()),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
