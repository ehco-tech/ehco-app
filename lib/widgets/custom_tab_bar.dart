import 'package:flutter/material.dart';

class CustomTabBar extends StatelessWidget {
  final TabController tabController;
  final VoidCallback? onTap;

  const CustomTabBar({super.key, required this.tabController, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      child: TabBar(
        controller: tabController,
        indicatorColor: Colors.white,
        indicatorWeight: 3,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey,
        labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        onTap: (_) {
          // Dismiss keyboard when any tab is tapped
          if (onTap != null) onTap!();
        },
        tabs: const [Tab(text: "HOT News"), Tab(text: "Following")],
      ),
    );
  }
}
