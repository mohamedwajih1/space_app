import 'package:flutter/material.dart';
import 'core/managers/routes_manager/routes_manager.dart';



void main() {
  runApp(SpaceApp());
}
class SpaceApp extends StatelessWidget {
  const SpaceApp({super.key});


  @override
  Widget build(BuildContext context)=>
      MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: RoutesManager.routes,
        initialRoute: RoutesManager.loginScreen,
      );
}
