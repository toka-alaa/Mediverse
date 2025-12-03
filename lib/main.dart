import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:mediverse/views/home_page.dart';

void main() {
  runApp( DevicePreview(
    enabled: true,
    builder: (context) => Mediverse()
  ),);
}

class Mediverse extends StatelessWidget {
  const Mediverse({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      home: HomePage(),

    );
  }
}