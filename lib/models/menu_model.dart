import 'package:flutter/material.dart';

class MenuSection {
  final String title;
  final IconData icon;
  final List<SubMenuItem> children;

  const MenuSection({
    required this.title,
    required this.icon,
    required this.children,
  });
}

class SubMenuItem {
  final String title;
  final int pageIndex;

  const SubMenuItem({
    required this.title,
    required this.pageIndex,
  });
}