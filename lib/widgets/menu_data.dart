import 'package:flutter/material.dart';
import 'package:flutter_frontend/models/menu_model.dart';

final List<MenuSection> menus = [

  /// Home
  MenuSection(
    title: "Home",
    icon: Icons.home_rounded,
    children: [],
  ),

  /// Services
  MenuSection(
    title: "Services",
    icon: Icons.check_box_outline_blank_rounded,
    children: const [

      SubMenuItem(title: "Employees", pageIndex: 1),
      SubMenuItem(title: "Attendance", pageIndex: 2),
      SubMenuItem(title: "Organization", pageIndex: 3),
      SubMenuItem(title: "Payroll", pageIndex: 4),
      SubMenuItem(title: "Reports", pageIndex: 5),
      SubMenuItem(title: "Leave", pageIndex: 6),

    ],
  ),

  /// User Management
  MenuSection(
    title: "User Management",
    icon: Icons.person_2_rounded,
    children: const [

      SubMenuItem(title: "Users", pageIndex: 7),
      SubMenuItem(title: "Roles", pageIndex: 8),

    ],
  ),

  /// Settings
  MenuSection(
    title: "Settings",
    icon: Icons.settings_outlined,
    children: const [

      SubMenuItem(title: "General", pageIndex: 9),

    ],
  ),

];