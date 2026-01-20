import 'package:flutter/material.dart';
import '../widgets/navbar_widget.dart';
import '../data/notifier.dart';
import '../data/theme_notifier.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  final List<Widget> pages = [
    const HomePage(),
    const ProfilePage(),
    const Center(child: Text('Call Screen')),
    const Center(child: Text('SMS Screen')),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: selectedPageNotifier,
      builder: (context, currentIndex, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Dark Mode Demo'),
            centerTitle: true,
            actions: [
              ValueListenableBuilder<ThemeMode>(
                valueListenable: themeNotifier,
                builder: (context, currentTheme, child) {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) {
                      return RotationTransition(
                        turns: child.key == const ValueKey('icon')
                            ? animation
                            : Tween<double>(
                                begin: 1,
                                end: 0,
                              ).animate(animation),
                        child: FadeTransition(opacity: animation, child: child),
                      );
                    },
                    child: IconButton(
                      key: const ValueKey('icon'),
                      icon: Icon(
                        currentTheme == ThemeMode.light
                            ? Icons.dark_mode
                            : Icons.light_mode,
                      ),
                      onPressed: toggleTheme,
                    ),
                  );
                },
              ),
            ],
          ),
          body: pages[currentIndex],
          bottomNavigationBar: NavbarWidget(
            currentIndex: currentIndex,
            onChanged: (index) {
              selectedPageNotifier.value = index;
            },
          ),
        );
      },
    );
  }
}
