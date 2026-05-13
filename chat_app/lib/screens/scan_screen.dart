import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'join_screen.dart';

class ScanScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Scan QR Code'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: MobileScanner(
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            if (barcode.rawValue != null) {
              String roomId = barcode.rawValue!;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => JoinRoomScreen(roomId: roomId)),
              );
              break;
            }
          }
        },
      ),
    );
  }
}
