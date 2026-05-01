import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'navroutes.dart';

class HomScreen extends StatefulWidget {
  const HomScreen({super.key});
  @override
  State<HomScreen> createState() => _HomScreenState();
}

class _HomScreenState extends State<HomScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowMaterialGrid: false,
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Demo Home Page'),
        ),
        body: Column(
          children: [
            const Center(
              child: Text('Hello World'),
            ),
            ElevatedButton(
              onPressed: () {
                // Get.to(() => const NavigationRoutes());
                Get.toNamed('/heightwidth');
              },
              child: const Text('Go to Navigation Routes'),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.snackbar('Hello', 'Login Successfully',
                colorText: Colors.white, backgroundColor: Colors.green);
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
