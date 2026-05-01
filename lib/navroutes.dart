import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'MyHomePage.dart';

class NavigationRoutes extends StatefulWidget {
  const NavigationRoutes({super.key});
  @override
  State<NavigationRoutes> createState() => _NavigationRoutesState();
}

class _NavigationRoutesState extends State<NavigationRoutes> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
      ),
      body: const Center(
        child: Text('Hello World'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.back();
        },
        child: const Icon(Icons.arrow_back),
      ),
    );
  }
}
