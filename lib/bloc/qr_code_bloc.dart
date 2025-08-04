import 'dart:convert';

import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../scan_record_model.dart';

part 'qr_code_event.dart';
part 'qr_code_state.dart';

class QRBloc extends Bloc<QREvent, QRState> {
  final List<ScanRecord> scanHistory = [];

  QRBloc() : super(QRInitial()) {
  on<ScanQRCode>((event, emit) async {
      try {
        final result = await BarcodeScanner.scan();
        final record = ScanRecord(result.rawContent);
        scanHistory.add(record);
        await _saveHistory(); // Save to shared preferences
        emit(QRScanSuccess(result.rawContent));
      } catch (e) {
        emit(QRScanFailure("Scan failed: ${e.toString()}"));
      }
    });

   on<FetchScanHistory>((event, emit) async {
      await _loadHistory(); // Load from shared preferences
      emit(QRScanHistory(scanHistory));
    });
    
  }
   Future<void> _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyList = scanHistory.map((record) => record.toMap()).toList();
    await prefs.setString('scan_history', jsonEncode(historyList));
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString('scan_history');
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      scanHistory.clear();
      scanHistory.addAll(jsonList.map((json) => ScanRecord.fromMap(json)).toList());
    }
  }
}
