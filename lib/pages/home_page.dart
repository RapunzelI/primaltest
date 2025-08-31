import 'package:flutter/material.dart';
import 'camera_page.dart';
import 'package:camera/camera.dart';

class HomePage extends StatelessWidget {
  final List<CameraDescription> cameras;
  const HomePage({super.key, required this.cameras});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home page")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // เปิดหน้า CameraPage ด้วยกล้องตัวแรก
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CameraPage(camera: cameras.first),
              ),
            );
          },
          child: const Text("Open Camera"),
        ),
      ),
    );
  }
}