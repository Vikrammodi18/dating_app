import 'package:dating_app/Home/home.dart';

import 'package:dating_app/navigation_provider.dart';
import 'package:dating_app/navigation_screen_enum.dart';
import 'package:dating_app/navigation_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyApp extends ConsumerStatefulWidget {
  MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  int currentIndex = 0;
  List<Icon> iconList = [
    Icon(Icons.home),
    Icon(Icons.favorite_border_rounded),
    Icon(Icons.chat_outlined),
    Icon(Icons.person_outline_outlined),
  ];
  Map<NavigationScreenEnum, Widget> bottomTabs = {
    NavigationScreenEnum.homeScreen: Home(),
    NavigationScreenEnum.favoriteScreen: Text("Favourite"),
    NavigationScreenEnum.chatScreen: Text("chats"),
    NavigationScreenEnum.profileScreen: Text("profile"),
  };

  @override
  Widget build(BuildContext context) {
    final screenTab = ref.watch(navigationProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Dating_app",
      theme: ThemeData(fontFamily: "Gilmer", brightness: Brightness.light),
      home: Scaffold(
        bottomNavigationBar: Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          height: 70,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color(0xff252527),

            borderRadius: BorderRadius.circular(50),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              NavigationWidget(
                icon: Icons.home,
                isActive: screenTab == NavigationScreenEnum.homeScreen,
                onTap: () {
                  ref
                      .read(navigationProvider.notifier)
                      .setScreen(NavigationScreenEnum.homeScreen);
                },
              ),
              NavigationWidget(
                icon: Icons.favorite_border_rounded,
                isActive: screenTab == NavigationScreenEnum.favoriteScreen,
                onTap: () {
                  ref
                      .read(navigationProvider.notifier)
                      .setScreen(NavigationScreenEnum.favoriteScreen);
                },
              ),
              NavigationWidget(
                icon: Icons.chat,
                isActive: screenTab == NavigationScreenEnum.chatScreen,
                onTap: () {
                  ref
                      .read(navigationProvider.notifier)
                      .setScreen(NavigationScreenEnum.chatScreen);
                },
              ),
              NavigationWidget(
                icon: Icons.person_2_outlined,
                isActive: screenTab == NavigationScreenEnum.profileScreen,
                onTap: () {
                  ref
                      .read(navigationProvider.notifier)
                      .setScreen(NavigationScreenEnum.profileScreen);
                },
              ),
            ],
          ),
        ),
        body: bottomTabs[screenTab],
      ),
    );
  }
}
