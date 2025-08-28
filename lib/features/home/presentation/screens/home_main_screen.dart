import 'package:flutter/material.dart';
import 'package:tdesign_base/features/home/presentation/screens/home_screen.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class HomeMainScreen extends StatefulWidget {
  const HomeMainScreen({super.key});

  @override
  State<HomeMainScreen> createState() => _HomeMainScreenState();
}

class _HomeMainScreenState extends State<HomeMainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: TDBottomTabBar(
        TDBottomTabBarBasicType.iconText,
        useVerticalDivider: false,
        navigationTabs: [
          TDBottomTabBarTabConfig(
            tabText: 'Home',
            selectedIcon: Icon(
              Icons.home,
              color: Theme.of(context).colorScheme.primary,
            ),
            unselectedIcon: Icon(
              Icons.home_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            onTap: () {
              // onTapTab(context, '标签1');
            },
          ),
          TDBottomTabBarTabConfig(
            tabText: 'Blocks',
            selectedIcon: Icon(
              TDIcons.chart_3d_filled,
              color: Theme.of(context).colorScheme.primary,
            ),
            unselectedIcon: Icon(
              TDIcons.chart_3d,
              color: Theme.of(context).colorScheme.primary,
            ),
            onTap: () {
              // onTapTab(context, '标签1');
            },
          ),
          TDBottomTabBarTabConfig(
            tabText: 'Profile',
            selectedIcon: Icon(
              TDIcons.user_filled,
              color: Theme.of(context).colorScheme.primary,
            ),
            unselectedIcon: Icon(
              TDIcons.user,
              color: Theme.of(context).colorScheme.primary,
            ),
            onTap: () {
              // onTapTab(context, '标签1');
            },
          ),
        ],
      ),
      body: IndexedStack(index: 0, children: [HomeScreen()]),
    );
  }
}
