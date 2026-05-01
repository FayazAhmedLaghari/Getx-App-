import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'counter_controller.dart';

class Counterapp extends StatelessWidget {
  const Counterapp({super.key});
  @override
  Widget build(BuildContext context) {
    print('Counter Value: ');
    final CounterController counterController =
        Get.put(CounterController()); // dependency injection
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Demo Home Page'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'You have pushed the button this many times:',
              ),
              Obx(() => Text(
                    '${counterController.counter}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  )),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            counterController.increment();
          },
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
