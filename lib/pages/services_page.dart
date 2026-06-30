import 'package:flutter/material.dart';
import 'package:flutter_frontend/widgets/services_card.dart';

class ServicesPage extends StatelessWidget {
  ServicesPage({super.key});

  final List<Map<String, dynamic>> items = [
    {
      "icon": Icons.people_outline_outlined,
      "title": "Employees",
      "description": "Manage employee information",
    },
    {
      "icon": Icons.badge_outlined,
      "title": "Attendance",
      "description": "Track employee attendance",
    },
    {
      "icon": Icons.business_outlined,
      "title": "Organization",
      "description": "Organization settings",
    },
    {
      "icon": Icons.security_outlined,
      "title": "Roles",
      "description": "Manage user permissions",
    },
    {
      "icon": Icons.inventory_outlined,
      "title": "Inventory",
      "description": "Manage stock and products",
    },
    {
      "icon": Icons.bar_chart_outlined,
      "title": "Reports",
      "description": "View business reports",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount;
        double childAspectRatio;

        if (constraints.maxWidth < 600) {
          crossAxisCount = 1;
          childAspectRatio = 3.6;
        } else if (constraints.maxWidth >= 600 && constraints.maxWidth < 800) {
          crossAxisCount = 1;
          childAspectRatio = 3.7;
        } else if (constraints.maxWidth < 1024) {
          crossAxisCount = 2;
          childAspectRatio = 3.0;
        } else if (constraints.maxWidth < 1400) {
          crossAxisCount = 3;
          childAspectRatio = 2.2;
        } else {
          crossAxisCount = 4;
          childAspectRatio = 2.2;
        }

        return GridView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, index) {
            return ServicesCard(
              icon: items[index]["icon"],
              title: items[index]["title"],
              description: items[index]["description"],
            );
          },
        );
      },
    );
  }
}
