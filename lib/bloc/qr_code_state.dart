part of 'qr_code_bloc.dart';

abstract class QRState extends Equatable {
  @override
  List<Object> get props => [];
}

class QRInitial extends QRState {}

class QRScanSuccess extends QRState {
  final String result;

  QRScanSuccess(this.result);

  @override
  List<Object> get props => [result];
}

class QRScanFailure extends QRState {
  final String message;

  QRScanFailure(this.message);

  @override
  List<Object> get props => [message];
}


class QRScanHistory extends QRState {
  final List<ScanRecord> history;

  QRScanHistory(this.history);

  @override
  List<Object> get props => [history];
}