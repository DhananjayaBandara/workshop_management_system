import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:collection/collection.dart';
import '../../services/api_service.dart';

class QRScanAttendanceScreen extends StatefulWidget {
  final int participantId;

  const QRScanAttendanceScreen({super.key, required this.participantId});

  @override
  State<QRScanAttendanceScreen> createState() => _QRScanAttendanceScreenState();
}

class _QRScanAttendanceScreenState extends State<QRScanAttendanceScreen> {
  late MobileScannerController _controller;
  bool _attendanceMarked = false;
  bool _isScanning = true;
  String? _feedbackMessage;
  final TextEditingController _manualTokenController = TextEditingController();
  bool _isTorchOn = false;
  CameraFacing _cameraFacing = CameraFacing.back;

  @override
  void initState() {
    super.initState();
    _controller = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: _cameraFacing,
      torchEnabled: _isTorchOn,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _manualTokenController.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture barcodes) async {
    if (_attendanceMarked || !_isScanning) return;
    
    final barcode = barcodes.barcodes.firstOrNull;
    if (barcode == null || barcode.rawValue == null) return;
    
    if (!mounted) return;
    
    setState(() {
      _attendanceMarked = true;
      _isScanning = false;
    });

    // Extract session token from QR code (assume it's in the URL as ?session_token=...)
    final uri = Uri.tryParse(barcode.rawValue!);
    final sessionToken = uri?.queryParameters['session_token'];
    
    if (sessionToken == null || sessionToken.isEmpty) {
      if (!mounted) return;
      setState(() {
        _feedbackMessage = 'Invalid QR code: session token not found.';
      });
      
      await _controller.stop();
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        Navigator.pop(context, _feedbackMessage);
      }
      return;
    }

    final data = await ApiService.markAttendanceViaQR(
      sessionToken: sessionToken,
      participantId: widget.participantId,
    );
    setState(() {
      _feedbackMessage = data['message'] ?? 'Unknown response.';
    });
    await _controller.stop();
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.pop(context, _feedbackMessage);
    }
  }

  Widget _buildUnsupportedPlatformView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.qr_code_scanner_rounded,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 20),
            const Text(
              'QR Scanning Not Supported',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            const Text(
              'QR code scanning is not supported on this platform.\n\n'
              'Please enter the session token manually:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _manualTokenController,
              decoration: const InputDecoration(
                labelText: 'Enter Session Token',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.qr_code),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.check_circle),
              label: const Text('Submit Token'),
              onPressed: _submitManualToken,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitManualToken() async {
    final token = _manualTokenController.text.trim();
    if (token.isEmpty) {
      setState(() {
        _feedbackMessage = 'Please enter a session token';
      });
      return;
    }
    _handleQRCode(token);
  }

  void _handleQRCode(String token) async {
    final data = await ApiService.markAttendanceViaQR(
      sessionToken: token,
      participantId: widget.participantId,
    );
    setState(() {
      _feedbackMessage = data['message'] ?? 'Unknown response.';
    });
    await Future.delayed(const Duration(seconds: 2));
    Navigator.pop(context, _feedbackMessage);
  }

  bool get _isMobilePlatform {
    if (kIsWeb) return false;
    return Platform.isAndroid || Platform.isIOS;
  }

  Future<void> _toggleTorch() async {
    try {
      await _controller.toggleTorch();
      setState(() {
        _isTorchOn = !_isTorchOn;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to toggle torch')),
        );
      }
    }
  }
  
  Future<void> _switchCamera() async {
    try {
      setState(() {
        _cameraFacing = _cameraFacing == CameraFacing.back 
            ? CameraFacing.front 
            : CameraFacing.back;
      });
      await _controller.stop();
      _controller = MobileScannerController(
        detectionSpeed: DetectionSpeed.normal,
        facing: _cameraFacing,
        torchEnabled: _isTorchOn,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to switch camera')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mark Attendance'),
        elevation: 0,
        actions: [
          IconButton(
            icon: _isTorchOn 
                ? const Icon(Icons.flash_on, color: Colors.yellow)
                : const Icon(Icons.flash_off, color: Colors.grey),
            onPressed: _toggleTorch,
          ),
          IconButton(
            icon: _cameraFacing == CameraFacing.back
                ? const Icon(Icons.camera_rear)
                : const Icon(Icons.camera_front),
            onPressed: _switchCamera,
          ),
        ],
      ),
      body: _isMobilePlatform
          ? Column(
              children: [
                Expanded(
                  flex: 4,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      MobileScanner(
                        controller: _controller,
                        onDetect: _onDetect,
                        errorBuilder: (context, error) {
                          return Center(
                            child: Text(
                              'Camera error: ${error.toString()}',
                              style: const TextStyle(color: Colors.red),
                            ),
                          );
                        },
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).primaryColor,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        margin: EdgeInsets.all(MediaQuery.of(context).size.width * 0.1),
                      ),
                    ],
                  ),
                ),
                if (_feedbackMessage != null)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      _feedbackMessage!,
                      style: const TextStyle(fontSize: 16, color: Colors.green),
                      textAlign: TextAlign.center,
                    ),
                  ),
                const SizedBox(height: 20),
                const Text(
                  'Or enter token manually:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _manualTokenController,
                    decoration: const InputDecoration(
                      labelText: 'Enter Session Token',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.qr_code),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Submit Token'),
                    onPressed: _submitManualToken,
                  ),
                ),
              ],
            )
          : _buildUnsupportedPlatformView(),
    );
  }
}
