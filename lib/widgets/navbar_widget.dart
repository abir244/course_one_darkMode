import 'package:flutter/material.dart';
import '../data/notifier.dart'; // the ValueNotifier

class NavbarWidget extends StatelessWidget {
  NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return NavigationBar(
          selectedIndex: selectedPage,
          onDestinationSelected: (index) {
            selectedPageNotifier.value = index; // auto update
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
            NavigationDestination(icon: Icon(Icons.call), label: 'Call'),
            NavigationDestination(icon: Icon(Icons.sms), label: 'SMS'),
          ],
        );
      },
    );
  }
}
