import 'package:flutter/material.dart';
import 'package:flutter_frontend/pages/home_page.dart';
import 'package:flutter_frontend/pages/permission_page.dart';
import 'package:flutter_frontend/pages/users_page.dart';
import 'package:flutter_frontend/pages/settings_page.dart';
import 'package:flutter_frontend/pages/services_page.dart';

class DashboardContent extends StatelessWidget {
  final int selectedIndex;

  const DashboardContent({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return const HomePage();

      case 1:
        return ServicesPage();

      case 2:
        return const UsersPage();

      case 3:
        return const PermissionPage();

      case 4:
        return const SettingsPage();

      default:
        return const HomePage();
    }
  }
}
