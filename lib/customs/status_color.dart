import 'package:flutter/material.dart';

Color getStatusBgColor(String status) {
  switch (status.toLowerCase()) {
    case 'active':
      return Color(0x20377E5E);
    case 'in active':
      return Color(0x20DC2B37);
    case 'deleted':
      return Color(0x20212529);
    default:
      return Color(0x20212529);
  }
}