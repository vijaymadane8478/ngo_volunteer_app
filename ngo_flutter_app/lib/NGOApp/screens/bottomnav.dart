import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ngo_flutter_app/NGOApp/controller/navigation_controller.dart';
import 'package:ngo_flutter_app/NGOApp/screens/home_screen.dart';
import 'package:ngo_flutter_app/NGOApp/screens/volunteer_list.dart';
import 'package:ngo_flutter_app/NGOApp/screens/volunteer_screen.dart';

class BottomNav extends StatelessWidget {
  BottomNav({super.key});

  // ✅ Use Get.find() here to use the already registered controller
  final NavigationController navController = Get.find();

  final List<Widget> _screens = [
    HomeScreen(),
    VolunteerScreen(),
    VolunteerListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: navController.selectedIndex.value,
          children: _screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.selectedIndex.value,
          onTap: navController.changeTab,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Volunteer',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: 'List'),
          ],
        ),
      ),
    );
  }
}
