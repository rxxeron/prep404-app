import 'package:flutter/material.dart';
import '../../../../core/theme/prep404_colors.dart';

class QrOmrScannerScreen extends StatefulWidget {
  final String? expectedPackId;
  const QrOmrScannerScreen({super.key, this.expectedPackId});

  @override
  State<QrOmrScannerScreen> createState() => _QrOmrScannerScreenState();
}

class _QrOmrScannerScreenState extends State<QrOmrScannerScreen> {
  bool _scanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OMR & QR Scanner (Mock)')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Prep404Colors.warmTangerine, width: 3),
                ),
                child: Center(
                  child: Icon(
                    _scanned ? Icons.check_circle_rounded : Icons.qr_code_scanner_rounded,
                    size: 84,
                    color: _scanned ? Prep404Colors.success : Prep404Colors.warmTangerine,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                _scanned
                    ? 'Pack Verified! 20/20 bubbles detected.'
                    : 'Camera preview is simulated in frontend-only mode.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => setState(() => _scanned = true),
                child: Text(_scanned ? 'Scanned ✓' : 'Simulate OMR Scan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
