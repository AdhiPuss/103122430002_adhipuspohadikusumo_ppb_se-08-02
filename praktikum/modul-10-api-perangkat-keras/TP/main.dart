import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CameraApp());
}

class CameraApp extends StatelessWidget {
  const CameraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CameraPage(),
    );
  }
}

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  List<CameraDescription> cameras = [];
  CameraController? controller;

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    initializeCameras();
  }

  Future<void> initializeCameras() async {
    try {
      cameras = await availableCameras();

      if (cameras.isEmpty) {
        throw Exception('Kamera tidak ditemukan');
      }

      final backCamera = cameras.firstWhere(
        (camera) =>
            camera.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      await startCamera(backCamera);
    } catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = 'Gagal mengakses kamera: $e';
          isLoading = false;
        });
      }
    }
  }

  Future<void> startCamera(CameraDescription camera) async {
    final newController = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    controller = newController;

    await newController.initialize();

    if (!mounted) return;

    setState(() {
      isLoading = false;
      errorMessage = null;
    });
  }

  Future<void> switchCamera() async {
    if (cameras.length < 2 || controller == null) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    final currentLens = controller!.description.lensDirection;

    final nextCamera = cameras.firstWhere(
      (camera) => camera.lensDirection != currentLens,
      orElse: () => cameras.first,
    );

    final oldController = controller;
    controller = null;

    await oldController!.dispose();

    try {
      await startCamera(nextCamera);
    } catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = 'Gagal mengganti kamera: $e';
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Camera Preview',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: isLoading
                  ? const CircularProgressIndicator(
                      color: Colors.green,
                    )
                  : errorMessage != null
                      ? Text(
                          errorMessage!,
                          style: const TextStyle(color: Colors.white),
                          textAlign: TextAlign.center,
                        )
                      : controller != null &&
                              controller!.value.isInitialized
                          ? AspectRatio(
                              aspectRatio:
                                  controller!.value.aspectRatio,
                              child: CameraPreview(controller!),
                            )
                          : const Text(
                              'Kamera tidak tersedia',
                              style: TextStyle(color: Colors.white),
                            ),
            ),
          ),
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 25),
            child: Center(
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : switchCamera,
                icon: const Icon(Icons.flip_camera_android),
                label: const Text('Switch Camera'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
