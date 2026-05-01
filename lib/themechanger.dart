import 'package:flutter/material.dart';
import 'package:get/get.dart';

class themechanger extends StatefulWidget {
  const themechanger({super.key});
  @override
  State<themechanger> createState() => _themechangerState();
}

class _themechangerState extends State<themechanger> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(
            child: ListTile(
              title: Text('Light Theme'),
              leading: Icon(Icons.light_mode),
              onTap: () {
                Get.defaultDialog(
                  title: 'Change Theme',
                  content: Text('Are you sure you want to change the theme?'),
                  onCancel: () {
                    Get.back();
                  },
                  onConfirm: () {
                    Get.changeTheme(ThemeData.light());
                    Get.back();
                  },
                );
              },
            ),
          ),
          FloatingActionButton(
              onPressed: () {
                Get.defaultDialog(
                  title: 'Change Theme',
                  content: Text('Are you sure you want to change the theme?'),
                  onCancel: () {
                    Get.back();
                  },
                  onConfirm: () {
                    Get.changeTheme(ThemeData.dark());
                    Get.back();
                  },
                );
              },
              child: Icon(Icons.dark_mode)),
        ],
      ),
    );
  }
}
