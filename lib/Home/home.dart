import 'package:dating_app/Home/controller.dart';
import 'package:dating_app/Home/match_tab.dart';
import 'package:dating_app/Home/near_you.dart';
import 'package:dating_app/Home/tab_button.dart';
import 'package:dating_app/core/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(matchTabProvider);
   
    return Scaffold(
      
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        flexibleSpace: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                scale: 0.5,
                'https://images.pexels.com/photos/2379005/pexels-photo-2379005.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
              ),
            ),
            title: Text(
              "Hello, Jason",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  color: AppColor.primaryColor,
                  size: 12,
                ),
                Text(
                  " Bali, Indonesia",
                  style: TextStyle(color: AppColor.cardText),
                ),
              ],
            ),
            trailing: Icon(Icons.notifications_none_outlined),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TabButton(
                  text: "Near You",
                  isActive: currentTab == MatchTab.nearYou,
                  onTap: () {
                    ref
                        .read(matchTabProvider.notifier)
                        .setTab(MatchTab.nearYou);
                  },
                ),

                TabButton(
                  text: "New Matches",
                  isActive: currentTab == MatchTab.newMatches,
                  onTap: () {
                    ref
                        .read(matchTabProvider.notifier)
                        .setTab(MatchTab.newMatches);
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: IndexedStack(
                index: currentTab == MatchTab.nearYou ? 0 : 1,
                children: [NearYou(), Text("new matches")],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
