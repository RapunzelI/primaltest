import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'pages/home_page.dart';

Future<void> main() async {
  // รอให้ Flutter binding พร้อมก่อน
  WidgetsFlutterBinding.ensureInitialized();

  // ดึง list กล้องใน device
  final cameras = await availableCameras();

  runApp(MyApp(cameras: cameras));
}

class MyApp extends StatelessWidget {
  final List<CameraDescription> cameras;
  const MyApp({super.key, required this.cameras});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(cameras: cameras),
    );
  }
}
