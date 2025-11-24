import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/routes.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(const FlutterCustomWidgets());
}

class FlutterCustomWidgets extends StatelessWidget {
  const FlutterCustomWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Widgets Showcase',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      initialRoute: Routes.Home_Screen,
      getPages: AppPages.pages,
    );
  }
}
