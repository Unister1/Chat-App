import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

PreferredSize myTabBar(TabController tabController, BuildContext context) {
  return PreferredSize(
    preferredSize: Size.fromHeight(50),

    child: TabBar(
      controller: tabController,
      indicatorWeight: 5,

      indicatorPadding: EdgeInsets.only(bottom: 5),
      padding: EdgeInsets.only(left: 2, right: 2),

      indicatorSize: TabBarIndicatorSize.label,
      indicatorColor: Theme.of(context).colorScheme.primary,
      labelColor: Colors.white, // Selected tab text color
      unselectedLabelColor: Colors.grey, // Unselected tab text color
      //indicator: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      labelStyle: Theme.of(context).textTheme.bodyLarge,
      unselectedLabelStyle: Theme.of(context).textTheme.labelLarge,

      tabs: [Tab(text: "Chats"), Tab(text: "Groups"), Tab(text: "Calls")],
    ),
  );
}
