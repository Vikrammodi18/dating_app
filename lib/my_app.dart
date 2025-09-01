import 'package:dating_app/Home/home.dart';
import 'package:dating_app/favorite/favorite_page.dart';

import 'package:dating_app/navigation_provider.dart';
import 'package:dating_app/navigation_screen_enum.dart';
import 'package:dating_app/navigation_widget.dart';
import 'package:dating_app/routes/app_routes.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyApp extends ConsumerStatefulWidget {
  MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {

  @override
  Widget build(BuildContext context) {

    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,

      title: "Dating_app",
      theme: ThemeData(
        appBarTheme: AppBarThemeData(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: "Gilmer",
        brightness: Brightness.light,
      ),
      
    );
  }
}
