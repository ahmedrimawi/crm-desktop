import 'package:flutter/material.dart';
import 'package:flutter_frontend/pages/charts_menu.dart';
import 'package:flutter_frontend/pages/home_page.dart';
import 'package:flutter_frontend/pages/project_menu.dart';
import 'package:flutter_frontend/pages/service_page.dart';
import 'package:flutter_frontend/pages/settings_page.dart';
import 'package:flutter_frontend/pages/tasks_menu.dart';
import 'package:flutter_frontend/pages/users_page.dart';

class SubMenu extends StatelessWidget {
  final int selectedMainMenu;

  const SubMenu({
    super.key,
    required this.selectedMainMenu,
  });

  @override
  Widget build(BuildContext context) {
    switch (selectedMainMenu) {
      case 0:
        return HomePage();

      case 1:
        return ServicesPage();

      case 2:
        return ProjectMenu();

      case 3:
        return TasksMenu();

      // case 4:
      //   return MailMenu();

      case 4:
        return ChartsMenu();

      case 5:
        return UsersPage();

      case 6:
        return SettingsPage();

      default:
        return SizedBox();
    }
  }
}