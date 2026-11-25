// CAMERA API
// sebelumnya tambahkan dependencies pada pada pubspec.yml
// Tambahkan dependencies camera :
//    camera: ^0.11.0+2
// Tambahkan permissin pada folder android/app/src/main/AndroidManifest.xml :
//    <uses-permission android:name="android.permission.CAMERA" />
// Sebelumnya saya run ini di device chrome karena kendala android studio yang terlalu bertat pada device saya

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'dart:typed_data';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Camera App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  CameraController? cameraController;
  XFile? capturedImage;
  Uint8List? capturedImageBytes;

  bool isCameraReady = false;
  bool isLoading = false;

  Future<void> openCamera() async {
    setState(() {
      isLoading = true;
      capturedImage = null;
    });

    try {
      final cameras = await availableCameras();

      if (cameras.isEmpty) {
        throw Exception('Kamera tidak ditemukan');
      }

      cameraController = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await cameraController!.initialize();

      if (!mounted) return;

      setState(() {
        isCameraReady = true;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        isCameraReady = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal membuka kamera: $e'),
        ),
      );
    }
  }

  Future<void> takePicture() async {
    if (cameraController == null ||
        !cameraController!.value.isInitialized) {
      return;
    }

    try {
      final image = await cameraController!.takePicture();
      final imageBytes = await image.readAsBytes();

      if (!mounted) return;
      setState(() {
        capturedImage = image;
        capturedImageBytes = imageBytes;
        isCameraReady = false;
      });

      await cameraController!.dispose();
      cameraController = null;

    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengambil gambar: $e'),
        ),
      );
    }
  }

  Future<void> retakePicture() async {
    await openCamera();
  }

  @override
  void dispose() {
    cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Camera App',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.camera_alt,
                size: 80,
                color: Colors.blue,
              ),

              const SizedBox(height: 20),

              const Text(
                'Aplikasi Kamera Flutter',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Tekan tombol di bawah untuk membuka kamera '
                'dan mengambil gambar.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 30),

              if (isCameraReady &&
                  cameraController != null &&
                  cameraController!.value.isInitialized)
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: AspectRatio(
                    aspectRatio:
                        cameraController!.value.aspectRatio,
                    child: CameraPreview(cameraController!),
                  ),
                ),

              if (capturedImage != null) ...[
                const Text(
                  'Hasil Foto:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.memory(
                    capturedImageBytes!,
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],

              const SizedBox(height: 30),

              if (!isCameraReady && capturedImage == null)
                ElevatedButton.icon(
                  onPressed: isLoading ? null : openCamera,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Buka Kamera'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),

              if (isCameraReady)
                ElevatedButton.icon(
                  onPressed: takePicture,
                  icon: const Icon(Icons.camera),
                  label: const Text('Ambil Foto'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),
                
              if (capturedImage != null)
                ElevatedButton.icon(
                  onPressed: retakePicture,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Foto Ulang'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),

              if (isLoading) ...[
                const SizedBox(height: 20),
                const CircularProgressIndicator(),
                const SizedBox(height: 10),
                const Text('Membuka kamera...'),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
