import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/restaurant_viewmodel.dart';
import 'views/restaurant_list_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RestaurantViewModel(),
      child: MaterialApp(
        title: 'Guía de Restaurantes',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const RestaurantListView(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

