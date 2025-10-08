import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:studenttablegetx/database/models/db_functions.dart';
import 'package:studenttablegetx/screens/splash_screen.dart';



const saveKey='UserLoggedIn';
Future<void> main()async {
  WidgetsFlutterBinding.ensureInitialized();
  final dbController=Get.put(DbController());
  await dbController.initializeDatabase();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:ScreenSplash(),
    );
  }
}
// how to do this in all pages:
// GetMaterialApp(
//   initialRoute: '/',
//   getPages: [
//     GetPage(name: '/', page: () => Liststudents()),
//     GetPage(name: '/login', page: () => LoginPage()),
//     GetPage(name: '/add', page: () => HomePage()), // optional
//   ],
// );

