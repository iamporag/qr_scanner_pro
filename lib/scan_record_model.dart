// scan_record.dart
class ScanRecord {
  final String result;
  final DateTime timestamp;

  ScanRecord(this.result, {DateTime? timestamp})
      : timestamp = timestamp ?? DateTime.now();

      //Convert ScanRecord to Map

      Map<String, dynamic> toMap() {
        return {
          'result' : result,
          'timestamp' : timestamp.toIso8601String(),
        };
      }

      // Convert Map To ScanRecord
      factory ScanRecord.fromMap(Map<String,dynamic> map) {
        return ScanRecord(
             map['result'],
             timestamp: DateTime.parse(map['timestamp']),
        );
      }
}
