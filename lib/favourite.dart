import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gext_app/favouriteController.dart';

class favouriteApp extends StatefulWidget {
  const favouriteApp({super.key});
  @override
  State<favouriteApp> createState() => _favouriteAppState();
}

class _favouriteAppState extends State<favouriteApp> {
  FavouriteController favouriteController = Get.put(FavouriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Favourite App',
            style: TextStyle(fontSize: 20),
          ),
        ),
        body: SafeArea(
          child: ListView.builder(
            itemCount: favouriteController.fruits.length,
            itemBuilder: (context, index) {
              return Card(
                color: Colors.green,
                child: ListTile(
                    title: Text(favouriteController.fruits[index]),
                    trailing: Obx(
                      () => Icon(
                        Icons.favorite,
                        color: favouriteController.emptyList
                                .contains(favouriteController.fruits[index])
                            ? Colors.red
                            : Colors.white,
                      ),
                    ),
                    onTap: () {
                      favouriteController
                          .toggleFavourite(favouriteController.fruits[index]);
                    }),
              );
            },
          ),
        ));
  }
}
