import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'switchcontroller.dart';

class switchvalue extends StatefulWidget {
  const switchvalue({super.key});
  @override
  State<switchvalue> createState() => _switchvalueState();
}

class _switchvalueState extends State<switchvalue> {
  SwitchController switchController = Get.put(SwitchController());
  @override
  Widget build(BuildContext context) {
    print('Switch Value: ${switchController.switchValue.value}');
    return Scaffold(
      body: Column(
        children: [
          Text(
            'Notification is ${switchController.switchValue.value ? 'ON' : 'OFF'}',
            style: const TextStyle(fontSize: 20),
          ),
          Obx(() => Switch(
                value: switchController.switchValue.value,
                onChanged: (value) {
                  switchController.toggleSwitch(value);
                },
              )),
        ],
      ),
    );
  }
}
