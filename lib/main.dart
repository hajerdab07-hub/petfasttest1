import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'services/store_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = StoreController.instance;
  await store.loadProducts();
  await store.recordVisitor();
  await store.refreshOrdersCount();

  runApp(PetfastApp(store: store));
}

class PetfastApp extends StatelessWidget {
  final StoreController store;

  const PetfastApp({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Petfast',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      home: WelcomeScreen(store: store),
    );
  }
}