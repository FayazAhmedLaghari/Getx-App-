import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'imagepickerController.dart';

class imagepicker extends StatefulWidget {
  const imagepicker({super.key});

  @override
  State<imagepicker> createState() => _imagepickerState();
}

class _imagepickerState extends State<imagepicker> {
  imagepickerController imagepickercontroller =
      Get.put(imagepickerController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Image Picker'),
        ),
        body: Obx(
          () => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                imagepickercontroller.imagePath.value.isEmpty
                    ? Text('No image selected')
                    : Image.file(
                        File(imagepickercontroller.imagePath.value),
                        height: 300,
                        width: 300,
                        fit: BoxFit.cover,
                      ),
                if (imagepickercontroller.errorMessage.value.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      imagepickercontroller.errorMessage.value,
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    imagepickercontroller.pickImage();
                  },
                  child: Text('Pick Image'),
                ),
              ],
            ),
          ),
        ));
  }
}
