import 'package:flutter/material.dart';
import 'package:get/get.dart';

class heightwidth extends StatefulWidget {
  const heightwidth({super.key});
  @override
  State<heightwidth> createState() => _heightwidthState();
}

class _heightwidthState extends State<heightwidth> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: Get.height * 0.2,
              width: Get.width * 0.5,
              color: Colors.red,
            ),
            Container(
              height: Get.height * 0.2,
              width: Get.width * 0.5,
              color: Colors.green,
            ),
            Container(
              height: Get.height * 0.2,
              width: Get.width * 0.5,
              color: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}
