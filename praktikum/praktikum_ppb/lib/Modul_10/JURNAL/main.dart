// import 'dart:io';
import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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

  XFile? capturedImage;
  Uint8List? capturedBytes;

  bool isLoading = true;
  bool isSwitching = false;
  bool isCapturing = false;

  String? errorMessage;

  @override
  void initState() {
    super.initState();
    initializeCamera();
  }

  Future<void> initializeCamera() async {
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
      if (!mounted) return;

      setState(() {
        errorMessage = 'Gagal membuka kamera: $e';
        isLoading = false;
      });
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
    if (isSwitching ||
        isCapturing ||
        controller == null ||
        cameras.length < 2) {
      return;
    }

    setState(() {
      isSwitching = true;
    });

    final currentLens =
        controller!.description.lensDirection;

    final nextCamera = cameras.firstWhere(
      (camera) => camera.lensDirection != currentLens,
    );

    final oldController = controller;
    controller = null;

    try {
      await oldController!.dispose();
      await startCamera(nextCamera);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Gagal mengganti kamera: $e';
        isLoading = false;
      });
    } finally {
      if (mounted) {
        setState(() {
          isSwitching = false;
        });
      }
    }
  }

  Future<void> capturePhoto() async {
    if (controller == null ||
        !controller!.value.isInitialized ||
        isCapturing ||
        isSwitching) {
      return;
    }

    setState(() {
      isCapturing = true;
    });

    try {
      final image = await controller!.takePicture();
      final bytes = await image.readAsBytes();

      if (!mounted) return;

      setState(() {
        capturedImage = image;
        capturedBytes = bytes;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengambil foto: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isCapturing = false;
        });
      }
    }
  }

  void showCapturedPhoto() {
    if (capturedImage == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(24),
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    capturedBytes!,
                    fit: BoxFit.contain,
                    height: MediaQuery.of(context).size.height * 0.65,
                    width: double.infinity,
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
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
          'Modul 10',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            )
          : errorMessage != null
              ? Center(
                  child: Text(
                    errorMessage!,
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                )
              : Stack(
                  children: [
                    Positioned.fill(
                      child: controller != null &&
                              controller!.value.isInitialized
                          ? Center(
                              child: AspectRatio(
                                aspectRatio:
                                    controller!.value.aspectRatio,
                                child: CameraPreview(controller!),
                              ),
                            )
                          : const Center(
                              child: Text(
                                'Kamera tidak tersedia',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                    ),

                    // Thumbnail hasil capture
                    if (capturedImage != null)
                      Positioned(
                        top: 16,
                        right: 16,
                        child: GestureDetector(
                          onTap: showCapturedPhoto,
                          child: Container(
                            width: 65,
                            height: 65,
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: Image.memory(
                                capturedBytes!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),

                    // Tombol kamera
                    Positioned(
                      bottom: 30,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Switch Camera
                          IconButton(
                            onPressed:
                                isSwitching || isCapturing
                                    ? null
                                    : switchCamera,
                            icon: const Icon(
                              Icons.flip_camera_android,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),

                          const SizedBox(width: 30),

                          // Capture
                          GestureDetector(
                            onTap: capturePhoto,
                            child: Container(
                              width: 58,
                              height: 58,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                              ),
                              child: Center(
                                child: isCapturing
                                    ? const SizedBox(
                                        width: 25,
                                        height: 25,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Container(
                                        width: 44,
                                        height: 44,
                                        decoration:
                                            const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (isSwitching)
                      const Positioned.fill(
                        child: ColoredBox(
                          color: Color(0x44000000),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
    );
  }
}
