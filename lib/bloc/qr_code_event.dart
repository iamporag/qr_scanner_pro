part of 'qr_code_bloc.dart';


abstract class QREvent extends Equatable {
  @override
  List<Object> get props => [];
}

class ScanQRCode extends QREvent {}
class FetchScanHistory extends QREvent {}